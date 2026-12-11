"""Genera el indice de busqueda offline (SQLite + FTS5) de lugares de Manabi desde OpenStreetMap.

Uso:
  python -I -X utf8 tool/map/build_search_index.py <ecuador-latest.osm.pbf> <salida.sqlite>

Incluye: poblados (place=*), lugares con nombre (escuelas, salud, iglesias, comercios...)
y calles con nombre (agrupadas por nombre y zona para no repetir cada tramo).
Datos (c) OpenStreetMap contributors, licencia ODbL.
"""
import sqlite3
import sys
import unicodedata

import osmium

# Recuadro de Manabi (lon_min, lat_min, lon_max, lat_max); el mismo que el del mapa.
BBOX = (-81.10, -2.00, -79.30, 0.50)

PLACE_KINDS = {
    "city": "Ciudad",
    "town": "Ciudad",
    "village": "Pueblo",
    "hamlet": "Recinto",
    "suburb": "Barrio",
    "neighbourhood": "Barrio",
    "quarter": "Barrio",
    "locality": "Sitio",
    "isolated_dwelling": "Sitio",
    "island": "Isla",
}
AMENITY_KINDS = {
    "school": "Escuela",
    "college": "Colegio",
    "university": "Universidad",
    "kindergarten": "Escuela",
    "hospital": "Hospital",
    "clinic": "Centro de salud",
    "doctors": "Centro de salud",
    "health_post": "Centro de salud",
    "pharmacy": "Farmacia",
    "place_of_worship": "Iglesia",
    "police": "Policía",
    "fire_station": "Bomberos",
    "townhall": "Municipio",
    "community_centre": "Casa comunal",
    "marketplace": "Mercado",
    "bus_station": "Terminal",
    "shelter": "Refugio",
    "social_facility": "Asistencia social",
}
ROAD_TYPES = {
    "primary", "secondary", "tertiary", "unclassified", "residential",
    "living_street", "trunk", "track", "service", "pedestrian", "road",
}


def inside(lat: float, lon: float) -> bool:
    return BBOX[0] <= lon <= BBOX[2] and BBOX[1] <= lat <= BBOX[3]


def fold(text: str) -> str:
    """Minusculas sin tildes, para buscar 'manta' o 'jipijapa' sin importar acentos."""
    norm = unicodedata.normalize("NFD", text.lower())
    return "".join(c for c in norm if unicodedata.category(c) != "Mn")


class Collector(osmium.SimpleHandler):
    def __init__(self) -> None:
        super().__init__()
        self.rows: list[tuple[str, str, float, float, int]] = []
        self.streets: dict[tuple[str, float, float], tuple[float, float]] = {}

    def _kind(self, tags) -> tuple[str, int] | None:
        place = tags.get("place")
        if place in PLACE_KINDS:
            # Rango: las ciudades aparecen antes que los barrios al buscar.
            rank = {"city": 0, "town": 1, "village": 2}.get(place, 3)
            return PLACE_KINDS[place], rank
        amenity = tags.get("amenity")
        if amenity in AMENITY_KINDS:
            return AMENITY_KINDS[amenity], 4
        if tags.get("healthcare"):
            return "Centro de salud", 4
        if tags.get("tourism") in ("hotel", "hostel", "attraction", "viewpoint"):
            return "Turismo", 5
        if tags.get("leisure") in ("park", "stadium", "sports_centre", "pitch"):
            return "Parque / deporte", 5
        if tags.get("shop"):
            return "Comercio", 6
        return None

    def node(self, n) -> None:
        name = n.tags.get("name")
        if not name or not n.location.valid():
            return
        lat, lon = n.location.lat, n.location.lon
        if not inside(lat, lon):
            return
        kind = self._kind(n.tags)
        if kind:
            self.rows.append((name, kind[0], lat, lon, kind[1]))

    def way(self, w) -> None:
        name = w.tags.get("name")
        if not name:
            return
        nodes = [nd for nd in w.nodes if nd.location.valid()]
        if not nodes:
            return
        mid = nodes[len(nodes) // 2].location
        lat, lon = mid.lat, mid.lon
        if not inside(lat, lon):
            return
        if w.tags.get("highway") in ROAD_TYPES:
            # Un mismo nombre en otra zona (~2 km) es otra calle: "Calle 1" existe en muchos pueblos.
            key = (name, round(lat / 0.02), round(lon / 0.02))
            self.streets.setdefault(key, (lat, lon))
            return
        kind = self._kind(w.tags)
        if kind:
            self.rows.append((name, kind[0], lat, lon, kind[1]))


def main() -> None:
    src, out = sys.argv[1], sys.argv[2]
    c = Collector()
    c.apply_file(src, locations=True)
    rows = c.rows + [(name, "Calle", lat, lon, 7) for (name, _, _), (lat, lon) in c.streets.items()]
    # Sin duplicados: OSM suele tener el mismo lugar como punto y como edificio. Mismo nombre
    # y tipo a menos de ~1 km = un solo resultado (las calles ya vienen agrupadas por zona).
    seen: set[tuple[str, str, int, int]] = set()
    unique = []
    for name, kind, lat, lon, rank in rows:
        k = (fold(name), kind, round(lat * 100), round(lon * 100))
        if k not in seen:
            seen.add(k)
            unique.append((name, kind, round(lat, 6), round(lon, 6), rank))

    db = sqlite3.connect(out)
    db.executescript(
        """
        DROP TABLE IF EXISTS places;
        DROP TABLE IF EXISTS places_fts;
        CREATE TABLE places (id INTEGER PRIMARY KEY, name TEXT NOT NULL, kind TEXT NOT NULL,
                             lat REAL NOT NULL, lng REAL NOT NULL, rank INTEGER NOT NULL);
        CREATE VIRTUAL TABLE places_fts USING fts5(folded, content='', tokenize='unicode61');
        """
    )
    for i, (name, kind, lat, lon, rank) in enumerate(unique, start=1):
        db.execute("INSERT INTO places VALUES (?,?,?,?,?,?)", (i, name, kind, lat, lon, rank))
        db.execute("INSERT INTO places_fts(rowid, folded) VALUES (?,?)", (i, fold(name)))
    db.commit()
    db.execute("VACUUM")
    db.close()
    kinds: dict[str, int] = {}
    for _, kind, *_ in unique:
        kinds[kind] = kinds.get(kind, 0) + 1
    print(f"{len(unique)} lugares -> {out}")
    for kind, n in sorted(kinds.items(), key=lambda x: -x[1]):
        print(f"  {kind}: {n}")


if __name__ == "__main__":
    main()

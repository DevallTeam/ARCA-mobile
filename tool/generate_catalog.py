"""Genera lib/core/catalog/catalog_data.dart desde tool/catalog.json (copia de backed-helper/docs/catalog.json).

Uso: python -I -X utf8 tool/generate_catalog.py
Las opciones van quemadas en la app para que el formulario funcione sin internet.
"""
import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
data = json.loads((ROOT / "tool" / "catalog.json").read_text(encoding="utf-8"))

def q(s: str) -> str:
    return "'" + s.replace("\\", "\\\\").replace("'", "\\'").replace("$", "\\$") + "'"

def camel(name: str) -> str:
    head, *rest = name.split("_")
    return head + "".join(p.capitalize() for p in rest)

out = ["// GENERADO por tool/generate_catalog.py. No editar a mano.", "import 'package:register_help_app/core/catalog/option.dart';", ""]
for name, items in data.items():
    out.append(f"const {camel(name)}Options = <Option>[")
    for it in items:
        parent = f", parent: {q(it['canton'])}" if "canton" in it else ""
        out.append(f"  Option({q(it['value'])}, {q(it['label'])}{parent}),")
    out.append("];\n")
(ROOT / "lib" / "core" / "catalog").mkdir(parents=True, exist_ok=True)
(ROOT / "lib" / "core" / "catalog" / "catalog_data.dart").write_text("\n".join(out), encoding="utf-8")
print("ok", {k: len(v) for k, v in data.items()})

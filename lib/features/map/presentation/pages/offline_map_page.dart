import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/error/failure_mapper.dart';
import 'package:register_help_app/features/map/domain/entities/map_entities.dart';
import 'package:register_help_app/features/map/presentation/map_theme.dart';
import 'package:register_help_app/features/map/presentation/providers/map_providers.dart';
import 'package:register_help_app/features/map/presentation/widgets/map_markers.dart';
import 'package:register_help_app/features/map/presentation/widgets/map_search.dart';
import 'package:register_help_app/shared/widgets/app_states.dart';
import 'package:vector_map_tiles/vector_map_tiles.dart';

/// Recuadro del mapa empaquetado (Manabi). La camara no sale de aqui: fuera no hay teselas.
final _bounds = LatLngBounds(
  const LatLng(-2.0, -81.1),
  const LatLng(0.5, -79.3),
);
final _theme = buildOfflineMapTheme();

/// Mapa offline de Manabi. Muestra marcadores y, en modo `pick`, permite tocar un punto
/// y devolverlo con "Usar este lugar".
class OfflineMapPage extends ConsumerStatefulWidget {
  const OfflineMapPage({super.key, required this.args});

  final MapArgs args;

  @override
  ConsumerState<OfflineMapPage> createState() => _OfflineMapPageState();
}

class _OfflineMapPageState extends ConsumerState<OfflineMapPage> {
  final _map = MapController();
  late MapPoint? _picked = widget.args.initialPick;
  Place? _found;

  LatLng _ll(MapPoint p) => LatLng(p.lat, p.lng);

  void _goTo(Place place) {
    setState(() => _found = place);
    _map.move(LatLng(place.lat, place.lng), 16);
  }

  @override
  Widget build(BuildContext context) {
    final args = widget.args;
    final tiles = ref.watch(mapTilesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(args.title)),
      body: tiles.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppErrorView(
          message: 'No se pudo abrir el mapa: ${failureMessage(e)}',
          onRetry: () => ref.invalidate(mapFilesProvider),
        ),
        data: (provider) => SafeArea(
          top: false,
          child: Stack(
            children: [
              FlutterMap(
                mapController: _map,
                options: MapOptions(
                  initialCenter: _ll(args.initialPick ?? args.center),
                  initialZoom: 16,
                  minZoom: 8,
                  maxZoom: 19,
                  cameraConstraint: CameraConstraint.containCenter(
                    bounds: _bounds,
                  ),
                  onTap: args.pick
                      ? (_, ll) => setState(
                          () => _picked = MapPoint(ll.latitude, ll.longitude),
                        )
                      : null,
                ),
                children: [
                  VectorTileLayer(
                    theme: _theme,
                    tileProviders: TileProviders({'protomaps': provider}),
                    // El archivo ya es local: no hace falta duplicarlo en cache de disco.
                    fileCacheTtl: Duration.zero,
                  ),
                  MarkerLayer(
                    markers: [
                      for (final m in args.markers)
                        pinMarker(context, m.point, m.label, m.kind),
                      if (_found != null)
                        placeMarker(
                          context,
                          MapPoint(_found!.lat, _found!.lng),
                          _found!.name,
                        ),
                      if (_picked != null)
                        pinMarker(
                          context,
                          _picked!,
                          args.pickLabel,
                          args.pickKind,
                        ),
                    ],
                  ),
                  SimpleAttributionLayer.singleLink(
                    text: '© OpenStreetMap contributors',
                  ),
                ],
              ),
              Positioned(
                top: 12,
                left: 12,
                right: 12,
                child: MapSearch(onSelected: _goTo),
              ),
              Positioned(
                right: 16,
                bottom: args.pick ? 112 : 40,
                child: FloatingActionButton.small(
                  heroTag: 'recenter',
                  tooltip: 'Volver a la ubicación del registro',
                  onPressed: () => _map.move(_ll(args.center), 16),
                  child: const Icon(Icons.my_location_rounded),
                ),
              ),
              if (args.pick)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: _PickBar(
                    picked: _picked,
                    hint: args.pickHint,
                    onConfirm: () => context.pop(_picked),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PickBar extends StatelessWidget {
  const _PickBar({
    required this.picked,
    required this.hint,
    required this.onConfirm,
  });

  final MapPoint? picked;
  final String hint;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(16),
      color: theme.colorScheme.surface,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Text(
                picked == null
                    ? hint
                    : '${picked!.lat.toStringAsFixed(5)}, ${picked!.lng.toStringAsFixed(5)}',
                style: theme.textTheme.bodyMedium,
              ),
            ),
            const SizedBox(width: 12),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(0, 46)),
              onPressed: picked == null ? null : onConfirm,
              child: const Text('Usar este lugar'),
            ),
          ],
        ),
      ),
    );
  }
}

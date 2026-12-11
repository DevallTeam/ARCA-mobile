import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/router/app_routes.dart';
import 'package:register_help_app/features/map/domain/entities/map_entities.dart';

/// Abre el mapa offline. En modo `pick` devuelve el punto elegido (o null si se cancela).
Future<MapPoint?> openOfflineMap(BuildContext context, MapArgs args) =>
    context.pushNamed<MapPoint>(AppRoutes.mapa, extra: args);

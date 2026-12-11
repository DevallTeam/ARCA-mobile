import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/location/location_service.dart';
import 'package:register_help_app/core/providers/location_providers.dart';

/// Muestra y gestiona el permiso de GPS (bienvenida y ajustes).
class GpsPermissionTile extends ConsumerWidget {
  const GpsPermissionTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final status = ref.watch(gpsStatusProvider).asData?.value;
    final notifier = ref.read(gpsStatusProvider.notifier);
    final granted = status == GpsPermission.granted;
    final (text, color) = switch (status) {
      GpsPermission.granted => ('Ubicación permitida', AppColors.success),
      GpsPermission.serviceOff => (
        'El GPS del teléfono está apagado',
        AppColors.warning,
      ),
      GpsPermission.deniedForever => (
        'Permiso bloqueado: actívalo en ajustes',
        AppColors.danger,
      ),
      _ => ('Falta el permiso de ubicación', AppColors.danger),
    };
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                granted ? Icons.check_circle : Icons.location_off_outlined,
                color: color,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  text,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          if (!granted) ...[
            const SizedBox(height: 12),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: () async {
                final r = await notifier.request();
                if (r == GpsPermission.deniedForever ||
                    r == GpsPermission.serviceOff) {
                  await notifier.openSettings();
                }
              },
              icon: const Icon(Icons.my_location),
              label: Text(
                status == GpsPermission.denied || status == null
                    ? 'Permitir ubicación'
                    : 'Abrir ajustes',
              ),
            ),
          ],
        ],
      ),
    );
  }
}

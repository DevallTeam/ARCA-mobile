import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/providers/location_providers.dart';
import 'package:register_help_app/features/records/presentation/forms/registro_form_state.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';

/// Estado del GPS en el resumen: sin permiso no se puede guardar. Funciona sin internet.
class GpsCard extends ConsumerWidget {
  const GpsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final status = ref.watch(registroFormProvider.select((s) => s.gpsStatus));
    final gps = ref.watch(registroFormProvider.select((s) => s.gps));
    final failure = ref.watch(registroFormProvider.select((s) => s.failure));
    final form = ref.read(registroFormProvider.notifier);
    final ready = status == GpsFixStatus.ready && gps != null;
    final loading = status == GpsFixStatus.loading;
    final locationFailure = failure is LocationFailure ? failure : null;
    final color = ready
        ? AppColors.success
        : (loading ? theme.colorScheme.primary : AppColors.danger);
    final title = ready
        ? 'Ubicación lista'
        : loading
        ? 'Obteniendo ubicación…'
        : 'Falta la ubicación';
    final detail = ready
        ? '${gps.lat.toStringAsFixed(5)}, ${gps.lng.toStringAsFixed(5)}'
              '${gps.accuracy == null ? '' : ' · ±${gps.accuracy!.round()} m'}'
        : loading
        ? 'Sin internet puede tardar un poco más. Mejor en un lugar abierto.'
        : (locationFailure?.message ??
              'Es obligatoria para guardar el registro.');
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              loading
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                  : Icon(
                      ready ? Icons.my_location : Icons.location_off_outlined,
                      color: color,
                    ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(detail, style: theme.textTheme.bodyMedium),
          if (gps?.mocked ?? false) ...[
            const SizedBox(height: 6),
            Text(
              'Atención: el teléfono reporta una ubicación simulada.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.warning,
              ),
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44)),
                onPressed: loading ? null : form.refreshGps,
                icon: const Icon(Icons.refresh, size: 18),
                label: Text(
                  ready ? 'Actualizar ubicación' : 'Capturar ubicación',
                ),
              ),
              if (locationFailure?.canOpenSettings ?? false)
                FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                  onPressed: () =>
                      ref.read(gpsStatusProvider.notifier).openSettings(),
                  icon: const Icon(Icons.settings_outlined, size: 18),
                  label: const Text('Abrir ajustes'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

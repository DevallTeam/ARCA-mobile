import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/providers/core_providers.dart';
import 'package:register_help_app/features/records/presentation/providers/records_providers.dart';
import 'package:register_help_app/features/sync/presentation/providers/sync_providers.dart';

/// Barra superior de "Mis registros": cuantos faltan por enviar y boton Sincronizar.
class SyncBar extends ConsumerWidget {
  const SyncBar({super.key});

  Future<void> _sync(BuildContext context, WidgetRef ref) async {
    final online = ref.read(connectivityProvider).asData?.value;
    debugPrint(
      '[SYNC] boton sincronizar (connectivity_plus online=$online); se intenta igual: el ping al servidor decide',
    );
    final messenger = ScaffoldMessenger.of(context);
    final state = await ref.read(syncControllerProvider.notifier).sync();
    final failure = state.failure;
    debugPrint('[SYNC] resultado: failure=$failure report=${state.report}');
    final report = state.report;
    final text = switch ((failure, report)) {
      (final Failure f, _) when f is UnauthorizedFailure =>
        'La clave de la app no es válida para este servidor',
      (final Failure f, _) => f.message,
      (_, final r?) when r.rejected > 0 =>
        '${r.synced} sincronizados · ${r.rejected} rechazados (revisa los marcados en rojo)',
      (_, final r?) when r.nothingToDo => 'Todo está al día',
      (_, final r?) =>
        '${r.synced} registros sincronizados${r.deleted > 0 ? ' · ${r.deleted} eliminados' : ''}',
      _ => 'Listo',
    };
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final pending = ref.watch(pendingCountProvider).asData?.value ?? 0;
    final online = ref.watch(connectivityProvider).asData?.value ?? false;
    final sync = ref.watch(syncControllerProvider);
    final color = !online
        ? AppColors.warning
        : (pending > 0 ? theme.colorScheme.primary : AppColors.success);
    final title = !online
        ? 'Sin conexión'
        : pending > 0
        ? '$pending por sincronizar'
        : 'Todo sincronizado';
    final subtitle = !online
        ? 'Tus registros se guardan en el teléfono'
        : sync.failure != null
        ? sync.failure!.message
        : 'Conectado';
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(
            !online
                ? Icons.cloud_off_rounded
                : (pending > 0
                      ? Icons.cloud_upload_outlined
                      : Icons.cloud_done_outlined),
            color: color,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size(0, 44),
              padding: const EdgeInsets.symmetric(horizontal: 14),
            ),
            onPressed: sync.running ? null : () => _sync(context, ref),
            icon: sync.running
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.sync_rounded, size: 20),
            label: Text(sync.running ? 'Enviando' : 'Sincronizar'),
          ),
        ],
      ),
    );
  }
}

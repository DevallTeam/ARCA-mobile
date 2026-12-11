import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/features/records/domain/entities/record_summary.dart';
import 'package:register_help_app/features/records/presentation/providers/records_providers.dart';
import 'package:register_help_app/features/records/presentation/widgets/confirm_delete.dart';
import 'package:register_help_app/features/records/presentation/widgets/record_card.dart';
import 'package:register_help_app/features/records/presentation/widgets/record_detail_body.dart';
import 'package:register_help_app/shared/widgets/app_card.dart';
import 'package:register_help_app/shared/widgets/app_states.dart';

class RegistroDetallePage extends ConsumerWidget {
  const RegistroDetallePage({super.key, required this.id});

  final String id;

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    SyncStatus status,
  ) async {
    final deleted = await confirmDeleteRecord(context, ref, id, status);
    if (deleted && context.mounted) context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final record = ref.watch(recordDetailProvider(id));
    final summary = ref.watch(recordSummaryProvider(id)).asData?.value;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro'),
        actions: [
          if (summary != null)
            IconButton(
              tooltip: 'Eliminar',
              onPressed: () => _delete(context, ref, summary.status),
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: record.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppErrorView(
          message: 'No se pudo abrir el registro',
          onRetry: () => ref.invalidate(recordDetailProvider(id)),
        ),
        data: (r) {
          if (r == null) {
            return const AppEmptyView(
              title: 'Este registro ya no existe',
              icon: Icons.search_off,
            );
          }
          return RecordDetailBody(
            record: r,
            header: Row(
              children: [
                if (summary != null) SyncStatusPill(summary.status),
                const SizedBox(width: 8),
                StatusPill(
                  label: clasificacionLabels[r.clasif] ?? r.clasif,
                  color: AppColors.classif(r.clasif),
                ),
                const Spacer(),
                Text(
                  'Solo lectura',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/core/utils/date_format.dart';
import 'package:register_help_app/features/records/domain/entities/record_summary.dart';
import 'package:register_help_app/shared/widgets/app_card.dart';

class SyncStatusPill extends StatelessWidget {
  const SyncStatusPill(this.status, {super.key});

  final SyncStatus status;

  @override
  Widget build(BuildContext context) => switch (status) {
    SyncStatus.pending => const StatusPill(
      label: 'Pendiente',
      color: AppColors.warning,
      icon: Icons.schedule,
    ),
    SyncStatus.syncing => const StatusPill(
      label: 'Enviando',
      color: AppColors.warning,
      icon: Icons.sync,
    ),
    SyncStatus.synced => const StatusPill(
      label: 'Sincronizado',
      color: AppColors.success,
      icon: Icons.cloud_done_outlined,
    ),
    SyncStatus.error => const StatusPill(
      label: 'Rechazado',
      color: AppColors.danger,
      icon: Icons.error_outline,
    ),
  };
}

class RecordCard extends StatelessWidget {
  const RecordCard({super.key, required this.record, required this.onTap});

  final RecordSummary record;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      record.headNombre,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  SyncStatusPill(record.status),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${record.headDoc.isEmpty ? 'Sin documento' : record.headDoc} · ${record.personas} ${record.personas == 1 ? 'persona' : 'personas'}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 12,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _Meta(
                    Icons.place_outlined,
                    labelOf(cantonOptions, record.canton),
                  ),
                  _Meta(
                    Icons.apartment_outlined,
                    record.organizacion.isEmpty
                        ? 'Sin ayuda'
                        : record.organizacion,
                  ),
                  _Meta(Icons.schedule, formatDateTime(record.createdAt)),
                ],
              ),
              const SizedBox(height: 10),
              StatusPill(
                label: clasificacionLabels[record.clasif] ?? record.clasif,
                color: AppColors.classif(record.clasif),
              ),
              if (record.status == SyncStatus.error &&
                  record.lastError != null) ...[
                const SizedBox(height: 10),
                Text(
                  record.lastError!,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.danger,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: theme.colorScheme.onSurfaceVariant),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            text,
            style: theme.textTheme.bodySmall,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_models.dart';

/// Dona de clasificacion (damnificado / afectado / sin afectacion) con leyenda.
class ClasifPie extends StatelessWidget {
  const ClasifPie({super.key, required this.buckets});

  final List<Bucket> buckets;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = buckets.fold<int>(0, (a, b) => a + b.count);
    if (total == 0) return Text('Sin datos', style: theme.textTheme.bodyMedium);
    return Row(
      children: [
        SizedBox(
          width: 130,
          height: 130,
          child: PieChart(
            PieChartData(
              sectionsSpace: 3,
              centerSpaceRadius: 34,
              sections: [
                for (final b in buckets)
                  PieChartSectionData(
                    value: b.count.toDouble(),
                    color: AppColors.classif(b.key),
                    radius: 22,
                    showTitle: false,
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final b in buckets)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: AppColors.classif(b.key),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          clasificacionLabels[b.key] ?? b.key,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                      Text(
                        '${b.count} (${(b.count * 100 / total).round()}%)',
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

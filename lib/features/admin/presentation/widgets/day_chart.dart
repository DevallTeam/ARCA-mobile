import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_models.dart';

/// Registros por dia (barras). Etiqueta del eje: dia/mes.
class DayChart extends StatelessWidget {
  const DayChart({super.key, required this.buckets});

  final List<Bucket> buckets;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final data = buckets.length > 31
        ? buckets.sublist(buckets.length - 31)
        : buckets;
    if (data.isEmpty) {
      return Text('Sin datos', style: theme.textTheme.bodyMedium);
    }
    final step = (data.length / 6).ceil().clamp(1, 31);
    return SizedBox(
      height: 190,
      child: BarChart(
        BarChartData(
          gridData: FlGridData(
            drawVerticalLine: false,
            getDrawingHorizontalLine: (_) => FlLine(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
              strokeWidth: 1,
            ),
          ),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 30,
                getTitlesWidget: (v, m) => v % 1 == 0
                    ? Text('${v.toInt()}', style: theme.textTheme.labelSmall)
                    : const SizedBox.shrink(),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 26,
                getTitlesWidget: (v, m) {
                  final i = v.toInt();
                  if (i < 0 || i >= data.length || i % step != 0) {
                    return const SizedBox.shrink();
                  }
                  final parts = data[i].key.split('-');
                  return Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      '${parts[2]}/${parts[1]}',
                      style: theme.textTheme.labelSmall,
                    ),
                  );
                },
              ),
            ),
          ),
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipItem: (g, gi, rod, ri) => BarTooltipItem(
                '${data[g.x].key}\n${rod.toY.toInt()} registros',
                const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
          barGroups: [
            for (var i = 0; i < data.length; i++)
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: data[i].count.toDouble(),
                    color: theme.colorScheme.primary,
                    width: data.length > 16 ? 7 : 14,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

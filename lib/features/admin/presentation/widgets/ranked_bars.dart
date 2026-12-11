import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_models.dart';

/// Barras horizontales ordenadas (categorias con muchas etiquetas largas). Un solo tono.
class RankedBars extends StatelessWidget {
  const RankedBars({
    super.key,
    required this.buckets,
    required this.label,
    this.maxItems = 8,
    this.color,
  });

  final List<Bucket> buckets;
  final String Function(String key) label;
  final int maxItems;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = buckets.take(maxItems).toList();
    if (items.isEmpty) {
      return Text(
        'Sin datos',
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      );
    }
    final max = items.map((b) => b.count).reduce((a, b) => a > b ? a : b);
    final c = color ?? theme.colorScheme.primary;
    return Column(
      children: [
        for (final b in items)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        label(b.key),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                    Text(
                      '${b.count}',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: LinearProgressIndicator(
                    value: max == 0 ? 0 : b.count / max,
                    minHeight: 8,
                    color: c,
                    backgroundColor: c.withValues(alpha: 0.12),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

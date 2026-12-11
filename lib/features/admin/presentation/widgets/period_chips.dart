import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/admin/presentation/providers/admin_providers.dart';

/// Atajos de periodo para el resumen.
class PeriodChips extends ConsumerWidget {
  const PeriodChips({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final f = ref.watch(adminFiltersControllerProvider);
    final c = ref.read(adminFiltersControllerProvider.notifier);
    final today = DateTime.now();
    DateTime day(int back) => DateTime(
      today.year,
      today.month,
      today.day,
    ).subtract(Duration(days: back));
    bool is_(int back) =>
        f.from != null &&
        f.from == day(back) &&
        f.to != null &&
        f.to!.year == today.year &&
        f.to!.month == today.month &&
        f.to!.day == today.day;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ChoiceChip(
            label: const Text('Todo'),
            selected: f.from == null && f.to == null,
            onSelected: (_) =>
                c.update((s) => s.copyWith(from: null, to: null)),
          ),
          const SizedBox(width: 8),
          ChoiceChip(
            label: const Text('Hoy'),
            selected: is_(0),
            onSelected: (_) =>
                c.update((s) => s.copyWith(from: day(0), to: day(0))),
          ),
          const SizedBox(width: 8),
          ChoiceChip(
            label: const Text('7 días'),
            selected: is_(6),
            onSelected: (_) =>
                c.update((s) => s.copyWith(from: day(6), to: day(0))),
          ),
          const SizedBox(width: 8),
          ChoiceChip(
            label: const Text('30 días'),
            selected: is_(29),
            onSelected: (_) =>
                c.update((s) => s.copyWith(from: day(29), to: day(0))),
          ),
        ],
      ),
    );
  }
}

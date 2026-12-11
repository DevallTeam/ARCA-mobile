import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/core/utils/date_format.dart';
import 'package:register_help_app/features/records/domain/entities/record_filters.dart';
import 'package:register_help_app/features/records/presentation/providers/records_providers.dart';
import 'package:register_help_app/shared/widgets/app_text_field.dart';
import 'package:register_help_app/shared/widgets/choice_group.dart';
import 'package:register_help_app/shared/widgets/search_select_field.dart';

const _clasifOptions = [
  Option('damnificado', 'Damnificado'),
  Option('afectado', 'Afectado'),
  Option('sin_afectacion', 'Sin afectación'),
];

class FiltersSheet extends ConsumerWidget {
  const FiltersSheet({super.key});

  Future<void> _pickRange(
    BuildContext context,
    WidgetRef ref,
    RecordFilters f,
  ) async {
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2024),
      lastDate: DateTime.now().add(const Duration(days: 1)),
      initialDateRange: f.from == null || f.to == null
          ? null
          : DateTimeRange(start: f.from!, end: f.to!),
      locale: const Locale('es'),
    );
    if (range != null) {
      ref
          .read(recordFiltersControllerProvider.notifier)
          .update((s) => s.copyWith(from: range.start, to: range.end));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final f = ref.watch(recordFiltersControllerProvider);
    final c = ref.read(recordFiltersControllerProvider.notifier);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Filtros',
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                TextButton(onPressed: c.clear, child: const Text('Limpiar')),
              ],
            ),
            const SizedBox(height: 12),
            SearchSelectField(
              label: 'Cantón',
              options: cantonOptions,
              value: f.canton,
              onChanged: (v) => c.update((s) => s.copyWith(canton: v)),
            ),
            const SizedBox(height: 16),
            SingleChoice(
              label: 'Evento',
              options: eventoOptions,
              value: f.evento,
              onChanged: (v) =>
                  c.update((s) => s.copyWith(evento: f.evento == v ? null : v)),
            ),
            const SizedBox(height: 16),
            SingleChoice(
              label: 'Clasificación',
              options: _clasifOptions,
              value: f.clasif,
              onChanged: (v) =>
                  c.update((s) => s.copyWith(clasif: f.clasif == v ? null : v)),
            ),
            const SizedBox(height: 16),
            AppTextField(
              label: 'Organización',
              initialValue: f.organizacion,
              prefixIcon: Icons.apartment_outlined,
              onChanged: (v) => c.update((s) => s.copyWith(organizacion: v)),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () => _pickRange(context, ref, f),
              icon: const Icon(Icons.date_range_outlined),
              label: Text(
                f.from == null || f.to == null
                    ? 'Rango de fechas'
                    : '${formatDate(f.from!)} – ${formatDate(f.to!)}',
              ),
            ),
            if (f.from != null)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () =>
                      c.update((s) => s.copyWith(from: null, to: null)),
                  child: const Text('Quitar fechas'),
                ),
              ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Ver resultados'),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/core/error/failure_mapper.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_models.dart';
import 'package:register_help_app/features/admin/presentation/pages/admin_shell.dart';
import 'package:register_help_app/features/admin/presentation/providers/admin_providers.dart';
import 'package:register_help_app/features/admin/presentation/widgets/admin_export_button.dart';
import 'package:register_help_app/features/admin/presentation/widgets/admin_filters_sheet.dart';
import 'package:register_help_app/features/admin/presentation/widgets/clasif_pie.dart';
import 'package:register_help_app/features/admin/presentation/widgets/day_chart.dart';
import 'package:register_help_app/features/admin/presentation/widgets/period_chips.dart';
import 'package:register_help_app/features/admin/presentation/widgets/ranked_bars.dart';
import 'package:register_help_app/features/admin/presentation/widgets/stat_strip.dart';
import 'package:register_help_app/shared/widgets/app_card.dart';
import 'package:register_help_app/shared/widgets/app_states.dart';

class AdminResumenPage extends ConsumerWidget {
  const AdminResumenPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filters = ref.watch(adminFiltersControllerProvider);
    final stats = ref.watch(adminStatsProvider(filters));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resumen'),
        actions: [
          IconButton(
            tooltip: 'Filtros',
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              showDragHandle: true,
              useSafeArea: true,
              builder: (_) => const AdminFiltersSheet(),
            ),
            icon: Badge(
              isLabelVisible: filters.isActive,
              smallSize: 9,
              child: const Icon(Icons.tune_rounded),
            ),
          ),
          const AdminExportButton(),
          const AdminLogoutButton(),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.refresh(adminStatsProvider(filters).future),
        child: stats.when(
          loading: () => const AppLoading(),
          error: (e, _) => AppErrorView(
            message: failureMessage(e),
            onRetry: () => ref.invalidate(adminStatsProvider(filters)),
          ),
          data: (s) => _Content(stats: s),
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.stats});

  final AdminStats stats;

  @override
  Widget build(BuildContext context) {
    final repetidos = stats.total('personasConRegistroMultiple');
    final ayudaRepetida = stats.total('personasConAyudaMultiple');
    final sinAyuda = stats.total('registrosSinAyuda');
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        const PeriodChips(),
        const SizedBox(height: 12),
        StatStrip(
          items: [
            StatItem(
              label: 'Registros',
              value: '${stats.total('registros')}',
              icon: Icons.assignment_outlined,
              caption: sinAyuda > 0 ? '$sinAyuda sin ayuda' : null,
            ),
            StatItem(
              label: 'Personas',
              value: '${stats.total('personas')}',
              icon: Icons.groups_outlined,
              color: AppColors.seed,
            ),
            StatItem(
              label: 'Organizaciones',
              value: '${stats.total('organizaciones')}',
              icon: Icons.apartment_outlined,
              color: const Color(0xFF1F7FA6),
            ),
            StatItem(
              label: 'Repetidos',
              value: '$repetidos',
              icon: Icons.content_copy_rounded,
              color: ayudaRepetida > 0
                  ? AppColors.danger
                  : repetidos > 0
                  ? AppColors.warning
                  : AppColors.success,
              caption: repetidos > 0 ? '$ayudaRepetida con ayuda ×2+' : null,
            ),
          ],
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Población',
          icon: Icons.diversity_3_outlined,
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (label, key) in const [
                ('Menores de 5', 'menores5'),
                ('Menores de 18', 'menores18'),
                ('65 o más', 'mayores65'),
                ('Embarazadas', 'embarazadas'),
                ('Discapacidad', 'discapacidad'),
                ('Mujeres', 'mujeres'),
                ('Desaparecidos', 'desaparecidos'),
                ('Fallecidos', 'fallecidos'),
              ])
                Chip(label: Text('$label · ${stats.total(key)}')),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Clasificación',
          icon: Icons.flag_outlined,
          child: ClasifPie(buckets: stats.porClasificacion),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Registros por día',
          icon: Icons.calendar_month_outlined,
          child: DayChart(buckets: stats.porDia),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Por cantón',
          icon: Icons.place_outlined,
          child: RankedBars(
            buckets: stats.porCanton,
            label: (k) => labelOf(cantonOptions, k),
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Por evento',
          icon: Icons.thunderstorm_outlined,
          child: RankedBars(
            buckets: stats.porEvento,
            label: (k) => labelOf(eventoOptions, k),
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Organizaciones que entregan',
          icon: Icons.apartment_outlined,
          child: RankedBars(
            buckets: stats.porOrganizacion,
            label: (k) => k,
            maxItems: 10,
            color: AppColors.amber,
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Tipos de ayuda entregada',
          icon: Icons.inventory_2_outlined,
          child: RankedBars(
            buckets: stats.porTipoAyuda,
            label: (k) => labelOf(ayudaOptions, k),
            maxItems: 10,
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Necesidades más frecuentes',
          icon: Icons.volunteer_activism_outlined,
          child: RankedBars(
            buckets: stats.porNecesidad,
            label: (k) => labelOf(necOptions, k),
            maxItems: 10,
            color: AppColors.warning,
          ),
        ),
      ],
    );
  }
}

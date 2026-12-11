import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/error/failure_mapper.dart';
import 'package:register_help_app/features/admin/presentation/pages/admin_shell.dart';
import 'package:register_help_app/features/admin/presentation/providers/admin_providers.dart';
import 'package:register_help_app/features/admin/presentation/widgets/admin_export_button.dart';
import 'package:register_help_app/features/admin/presentation/widgets/duplicate_card.dart';
import 'package:register_help_app/features/admin/presentation/widgets/pager.dart';
import 'package:register_help_app/shared/widgets/app_states.dart';

/// Personas registradas mas de una vez (cruce por documento entre jefes y miembros).
/// Estar registrada dos veces no significa haber recibido dos ayudas: el selector
/// "Ayuda repetida" deja solo a quienes recibieron ayuda en mas de un registro.
class AdminRepetidasPage extends ConsumerStatefulWidget {
  const AdminRepetidasPage({super.key});

  @override
  ConsumerState<AdminRepetidasPage> createState() => _AdminRepetidasPageState();
}

class _AdminRepetidasPageState extends ConsumerState<AdminRepetidasPage> {
  int _page = 1;
  bool _soloAyuda = false;

  @override
  Widget build(BuildContext context) {
    final filters = ref.watch(adminFiltersControllerProvider);
    final theme = Theme.of(context);
    final data = ref.watch(adminDuplicatesProvider(filters, _page, _soloAyuda));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registros repetidos'),
        actions: const [AdminExportButton(), AdminLogoutButton()],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: SizedBox(
              width: double.infinity,
              child: SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(
                    value: false,
                    label: Text('Registro repetido'),
                    icon: Icon(Icons.content_copy_rounded),
                  ),
                  ButtonSegment(
                    value: true,
                    label: Text('Ayuda repetida'),
                    icon: Icon(Icons.repeat),
                  ),
                ],
                selected: {_soloAyuda},
                onSelectionChanged: (v) => setState(() {
                  _soloAyuda = v.first;
                  _page = 1;
                }),
              ),
            ),
          ),
          Expanded(
            child: data.when(
              loading: () => const AppLoading(),
              error: (e, _) => AppErrorView(
                message: failureMessage(e),
                onRetry: () => ref.invalidate(
                  adminDuplicatesProvider(filters, _page, _soloAyuda),
                ),
              ),
              data: (page) => Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Text(
                      _soloAyuda
                          ? '${page.total} ${page.total == 1 ? 'persona recibió' : 'personas recibieron'} ayuda en más de un registro.'
                          : '${page.total} ${page.total == 1 ? 'persona aparece' : 'personas aparecen'} en más de un registro. '
                                'Se cruza por documento; quien no tiene documento no se puede identificar.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  Expanded(
                    child: page.items.isEmpty
                        ? AppEmptyView(
                            title: _soloAyuda
                                ? 'Sin ayudas repetidas'
                                : 'Sin registros repetidos',
                            message: _soloAyuda
                                ? 'Nadie recibió ayuda en más de un registro.'
                                : 'Ninguna persona aparece en más de un registro.',
                            icon: Icons.verified_outlined,
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                            itemCount: page.items.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (_, i) =>
                                DuplicateCard(d: page.items[i]),
                          ),
                  ),
                  Pager(
                    page: page.page,
                    pages: page.pages,
                    total: page.total,
                    onPage: (p) => setState(() => _page = p),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/core/error/failure_mapper.dart';
import 'package:register_help_app/core/router/app_routes.dart';
import 'package:register_help_app/core/utils/date_format.dart';
import 'package:register_help_app/features/admin/presentation/providers/admin_providers.dart';
import 'package:register_help_app/shared/widgets/app_card.dart';
import 'package:register_help_app/shared/widgets/app_states.dart';
import 'package:register_help_app/shared/widgets/key_value_row.dart';

/// Todos los registros de una persona, indicando en cuales recibio ayuda.
class AdminPersonaPage extends ConsumerWidget {
  const AdminPersonaPage({
    super.key,
    required this.docTipo,
    required this.docNum,
  });

  final String docTipo;
  final String docNum;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(adminHistoryProvider(docTipo, docNum));
    return Scaffold(
      appBar: AppBar(title: Text('${labelOf(docOptions, docTipo)} $docNum')),
      body: history.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppErrorView(
          message: failureMessage(e),
          onRetry: () => ref.invalidate(adminHistoryProvider(docTipo, docNum)),
        ),
        data: (items) => ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: items.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, i) {
            final h = items[i];
            return Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => context.pushNamed(
                  AppRoutes.adminDetalle,
                  pathParameters: {'id': h.recordId},
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              h.recibioAyuda
                                  ? 'Registro ${i + 1} · ${h.organizacion}'
                                  : 'Registro ${i + 1} · Sin ayuda',
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                          StatusPill(
                            label: h.comoJefe ? 'Jefe/a' : 'Miembro',
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      KeyValueRow('Fecha', formatDateTime(h.createdAt)),
                      KeyValueRow(
                        'Ayuda',
                        h.recibioAyuda
                            ? labelsOf(ayudaOptions, h.ayudaTipos)
                            : 'No recibió ayuda',
                      ),
                      if (h.recibioAyuda)
                        KeyValueRow('Detalle', h.detalle ?? ''),
                      KeyValueRow('Cantón', labelOf(cantonOptions, h.canton)),
                      KeyValueRow('Registró', h.registrador),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

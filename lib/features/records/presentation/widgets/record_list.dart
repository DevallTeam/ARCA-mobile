import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/router/app_routes.dart';
import 'package:register_help_app/features/records/domain/entities/record_filters.dart';
import 'package:register_help_app/features/records/presentation/providers/records_providers.dart';
import 'package:register_help_app/features/records/presentation/widgets/confirm_delete.dart';
import 'package:register_help_app/features/records/presentation/widgets/record_card.dart';
import 'package:register_help_app/shared/widgets/app_states.dart';

/// Lista de una pestaña (locales o sincronizados). Se actualiza sola con la base local.
class RecordList extends ConsumerWidget {
  const RecordList({super.key, required this.tab});

  final RecordTab tab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filters = ref.watch(recordFiltersControllerProvider);
    final async = ref.watch(recordListProvider(tab, filters));
    return async.when(
      loading: () => const AppLoading(),
      error: (e, _) => AppErrorView(
        message: 'No se pudieron cargar los registros',
        onRetry: () => ref.invalidate(recordListProvider(tab, filters)),
      ),
      data: (items) {
        if (items.isEmpty) {
          final searching = filters.isActive || filters.query.isNotEmpty;
          return AppEmptyView(
            icon: searching
                ? Icons.search_off
                : (tab == RecordTab.local
                      ? Icons.edit_note_outlined
                      : Icons.cloud_done_outlined),
            title: searching
                ? 'Sin resultados'
                : tab == RecordTab.local
                ? 'No hay registros pendientes'
                : 'Aún no hay registros sincronizados',
            message: searching
                ? 'Prueba con otros filtros o borra la búsqueda.'
                : tab == RecordTab.local
                ? 'Los registros que guardes aparecerán aquí hasta que se envíen al servidor.'
                : 'Aparecerán aquí cuando se sincronicen.',
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          itemCount: items.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, i) {
            final r = items[i];
            return Dismissible(
              key: ValueKey(r.id),
              direction: DismissDirection.endToStart,
              confirmDismiss: (_) =>
                  confirmDeleteRecord(context, ref, r.id, r.status),
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 24),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.error,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.delete_outline, color: Colors.white),
              ),
              child: RecordCard(
                record: r,
                onTap: () => context.pushNamed(
                  AppRoutes.registroDetalle,
                  pathParameters: {'id': r.id},
                ),
              ),
            );
          },
        );
      },
    );
  }
}

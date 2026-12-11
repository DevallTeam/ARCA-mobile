import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/core/error/failure_mapper.dart';
import 'package:register_help_app/core/router/app_routes.dart';
import 'package:register_help_app/features/admin/presentation/pages/admin_shell.dart';
import 'package:register_help_app/features/admin/presentation/providers/admin_providers.dart';
import 'package:register_help_app/features/admin/presentation/widgets/admin_export_button.dart';
import 'package:register_help_app/features/admin/presentation/widgets/admin_filters_sheet.dart';
import 'package:register_help_app/features/admin/presentation/widgets/admin_records_table.dart';
import 'package:register_help_app/features/admin/presentation/widgets/pager.dart';
import 'package:register_help_app/shared/widgets/app_states.dart';

/// Tabla paginada de todos los registros (solo lectura).
class AdminRegistrosPage extends ConsumerStatefulWidget {
  const AdminRegistrosPage({super.key});

  @override
  ConsumerState<AdminRegistrosPage> createState() => _AdminRegistrosPageState();
}

class _AdminRegistrosPageState extends ConsumerState<AdminRegistrosPage> {
  int _page = 1;
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _search(String v) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      setState(() => _page = 1);
      ref
          .read(adminFiltersControllerProvider.notifier)
          .update((s) => s.copyWith(q: v));
    });
  }

  @override
  Widget build(BuildContext context) {
    final filters = ref.watch(adminFiltersControllerProvider);
    ref.listen(adminFiltersControllerProvider, (a, b) {
      if (a != null && a.copyWith(q: '') != b.copyWith(q: '') && _page != 1) {
        setState(() => _page = 1);
      }
    });
    final records = ref.watch(adminRecordsProvider(filters, _page));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registros'),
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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: TextField(
              onChanged: _search,
              decoration: const InputDecoration(
                hintText: 'Buscar por nombre, cédula, comunidad…',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: records.when(
              loading: () => const AppLoading(),
              error: (e, _) => AppErrorView(
                message: failureMessage(e),
                onRetry: () =>
                    ref.invalidate(adminRecordsProvider(filters, _page)),
              ),
              data: (data) => data.items.isEmpty
                  ? const AppEmptyView(
                      title: 'Sin registros',
                      message: 'No hay registros con estos filtros.',
                      icon: Icons.search_off,
                    )
                  : Column(
                      children: [
                        Expanded(
                          child: AdminRecordsTable(
                            rows: data.items,
                            onOpen: (id) => context.pushNamed(
                              AppRoutes.adminDetalle,
                              pathParameters: {'id': id},
                            ),
                          ),
                        ),
                        Pager(
                          page: data.page,
                          pages: data.pages,
                          total: data.total,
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

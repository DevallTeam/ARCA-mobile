import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/records/domain/entities/record_filters.dart';
import 'package:register_help_app/features/records/presentation/providers/records_providers.dart';
import 'package:register_help_app/features/records/presentation/widgets/export_button.dart';
import 'package:register_help_app/features/records/presentation/widgets/filters_sheet.dart';
import 'package:register_help_app/features/records/presentation/widgets/record_list.dart';

/// "Mis registros": pestañas Locales / Sincronizados, busqueda y filtros. `syncBar` lo inyecta `app/`.
class RegistrosPage extends ConsumerStatefulWidget {
  const RegistrosPage({super.key, required this.syncBar});

  final Widget syncBar;

  @override
  ConsumerState<RegistrosPage> createState() => _RegistrosPageState();
}

class _RegistrosPageState extends ConsumerState<RegistrosPage> {
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearch(String v) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      ref
          .read(recordFiltersControllerProvider.notifier)
          .update((s) => s.copyWith(query: v));
    });
  }

  @override
  Widget build(BuildContext context) {
    final filters = ref.watch(recordFiltersControllerProvider);
    final local = ref
        .watch(recordListProvider(RecordTab.local, filters))
        .asData
        ?.value
        .length;
    final synced = ref
        .watch(recordListProvider(RecordTab.synced, filters))
        .asData
        ?.value
        .length;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Mis registros'),
          actions: [
            IconButton(
              tooltip: 'Filtros',
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                showDragHandle: true,
                useSafeArea: true,
                builder: (_) => const FiltersSheet(),
              ),
              icon: Badge(
                isLabelVisible: filters.isActive,
                smallSize: 9,
                child: const Icon(Icons.tune_rounded),
              ),
            ),
            const ExportButton(),
          ],
        ),
        body: Column(
          children: [
            widget.syncBar,
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                onChanged: _onSearch,
                textInputAction: TextInputAction.search,
                decoration: const InputDecoration(
                  hintText: 'Buscar por nombre, cédula, comunidad…',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
            TabBar(
              dividerColor: Colors.transparent,
              tabs: [
                Tab(text: 'Locales${local == null ? '' : ' ($local)'}'),
                Tab(text: 'Sincronizados${synced == null ? '' : ' ($synced)'}'),
              ],
            ),
            const Expanded(
              child: TabBarView(
                children: [
                  RecordList(tab: RecordTab.local),
                  RecordList(tab: RecordTab.synced),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

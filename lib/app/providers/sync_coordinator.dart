import 'package:flutter/foundation.dart';

import 'dart:async';

import 'package:register_help_app/core/providers/core_providers.dart';
import 'package:register_help_app/features/records/presentation/providers/records_providers.dart';
import 'package:register_help_app/features/sync/presentation/providers/sync_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sync_coordinator.g.dart';

/// Sincroniza sola cuando hay internet y registros por enviar: al recuperar la red, al guardar
/// un registro nuevo y cada 90 s. Un fallo silencioso queda en `SyncController`; no molesta al usuario.
@Riverpod(keepAlive: true)
class SyncCoordinator extends _$SyncCoordinator {
  Timer? _timer;
  Timer? _debounce;
  int _lastPending = 0;

  @override
  void build() {
    ref.onDispose(() {
      _timer?.cancel();
      _debounce?.cancel();
    });
    ref.listen(connectivityProvider, (prev, next) {
      final online = next.asData?.value ?? false;
      if (online && prev?.asData?.value != true) _schedule();
    });
    ref.listen(pendingCountProvider, (prev, next) {
      final count = next.asData?.value ?? 0;
      if (count > _lastPending) _schedule();
      _lastPending = count;
    });
    _timer = Timer.periodic(const Duration(seconds: 90), (_) => _schedule());
    _schedule();
  }

  void _schedule() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 2), _run);
  }

  Future<void> _run() async {
    debugPrint(
      '[SYNC] coordinador: online=${ref.read(connectivityProvider).asData?.value} pendientes=${ref.read(pendingCountProvider).asData?.value}',
    );
    if (!(ref.read(connectivityProvider).asData?.value ?? false)) return;
    if ((ref.read(pendingCountProvider).asData?.value ?? 0) == 0) return;
    await ref.read(syncControllerProvider.notifier).sync();
  }
}

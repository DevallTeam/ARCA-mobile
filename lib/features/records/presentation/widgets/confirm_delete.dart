import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/records/domain/entities/record_summary.dart';
import 'package:register_help_app/features/records/presentation/providers/records_providers.dart';

/// Pide confirmacion y elimina. Devuelve `true` si se elimino.
/// Los registros ya sincronizados tambien se borran del servidor en la proxima sincronizacion.
Future<bool> confirmDeleteRecord(
  BuildContext context,
  WidgetRef ref,
  String id,
  SyncStatus status,
) async {
  final synced = status == SyncStatus.synced;
  final ok = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      icon: const Icon(Icons.delete_outline, size: 32),
      title: const Text('¿Eliminar registro?'),
      content: Text(
        synced
            ? 'Se eliminará de este teléfono y del servidor en la próxima sincronización. No se puede deshacer.'
            : 'Se eliminará de este teléfono. No se puede deshacer.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            minimumSize: const Size(110, 44),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text('Eliminar'),
        ),
      ],
    ),
  );
  if (!(ok ?? false)) return false;
  final result = await ref.read(deleteRecordUseCaseProvider)(id);
  return result.isRight();
}

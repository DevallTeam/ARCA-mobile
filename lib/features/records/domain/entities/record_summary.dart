import 'package:equatable/equatable.dart';

enum SyncStatus {
  pending,
  syncing,
  synced,
  error;

  static SyncStatus parse(String v) => SyncStatus.values.firstWhere(
    (s) => s.name == v,
    orElse: () => SyncStatus.pending,
  );
}

/// Fila ligera para listados (no carga el JSON completo).
final class RecordSummary extends Equatable {
  const RecordSummary({
    required this.id,
    required this.createdAt,
    required this.headNombre,
    required this.headDoc,
    required this.canton,
    required this.evento,
    required this.organizacion,
    required this.clasif,
    required this.personas,
    required this.status,
    this.lastError,
    this.syncedAt,
  });

  final String id;
  final DateTime createdAt;
  final String headNombre;
  final String headDoc;
  final String canton;
  final String evento;
  final String organizacion;
  final String clasif;
  final int personas;
  final SyncStatus status;
  final String? lastError;
  final DateTime? syncedAt;

  @override
  List<Object?> get props => [id, createdAt, status, lastError, syncedAt];
}

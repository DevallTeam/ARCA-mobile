import 'package:equatable/equatable.dart';

/// Resultado de una corrida de sincronizacion.
final class SyncReport extends Equatable {
  const SyncReport({
    this.uploaded = 0,
    this.alreadyOnServer = 0,
    this.rejected = 0,
    this.deleted = 0,
    this.pendingLeft = 0,
  });

  final int uploaded;
  final int alreadyOnServer;
  final int rejected;
  final int deleted;
  final int pendingLeft;

  int get synced => uploaded + alreadyOnServer;
  bool get nothingToDo =>
      synced == 0 && rejected == 0 && deleted == 0 && pendingLeft == 0;

  SyncReport copyWith({
    int? uploaded,
    int? alreadyOnServer,
    int? rejected,
    int? deleted,
    int? pendingLeft,
  }) => SyncReport(
    uploaded: uploaded ?? this.uploaded,
    alreadyOnServer: alreadyOnServer ?? this.alreadyOnServer,
    rejected: rejected ?? this.rejected,
    deleted: deleted ?? this.deleted,
    pendingLeft: pendingLeft ?? this.pendingLeft,
  );

  @override
  List<Object?> get props => [
    uploaded,
    alreadyOnServer,
    rejected,
    deleted,
    pendingLeft,
  ];
}

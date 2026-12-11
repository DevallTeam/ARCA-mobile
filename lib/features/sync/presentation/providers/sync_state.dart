import 'package:equatable/equatable.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/features/sync/domain/entities/sync_report.dart';

final class SyncState extends Equatable {
  const SyncState({
    this.running = false,
    this.report,
    this.failure,
    this.lastSyncAt,
  });

  final bool running;
  final SyncReport? report;
  final Failure? failure;
  final DateTime? lastSyncAt;

  SyncState copyWith({
    bool? running,
    SyncReport? report,
    Failure? failure,
    DateTime? lastSyncAt,
    bool clearFailure = false,
  }) => SyncState(
    running: running ?? this.running,
    report: report ?? this.report,
    failure: clearFailure ? null : (failure ?? this.failure),
    lastSyncAt: lastSyncAt ?? this.lastSyncAt,
  );

  @override
  List<Object?> get props => [running, report, failure, lastSyncAt];
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'records_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(recordsRepository)
final recordsRepositoryProvider = RecordsRepositoryProvider._();

final class RecordsRepositoryProvider
    extends
        $FunctionalProvider<
          RecordsRepository,
          RecordsRepository,
          RecordsRepository
        >
    with $Provider<RecordsRepository> {
  RecordsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recordsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recordsRepositoryHash();

  @$internal
  @override
  $ProviderElement<RecordsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RecordsRepository create(Ref ref) {
    return recordsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecordsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecordsRepository>(value),
    );
  }
}

String _$recordsRepositoryHash() => r'4c98620f9dc41b0292b6c2fa78fdb5e62528c1aa';

@ProviderFor(saveRecordUseCase)
final saveRecordUseCaseProvider = SaveRecordUseCaseProvider._();

final class SaveRecordUseCaseProvider
    extends
        $FunctionalProvider<
          SaveRecordUseCase,
          SaveRecordUseCase,
          SaveRecordUseCase
        >
    with $Provider<SaveRecordUseCase> {
  SaveRecordUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveRecordUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveRecordUseCaseHash();

  @$internal
  @override
  $ProviderElement<SaveRecordUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SaveRecordUseCase create(Ref ref) {
    return saveRecordUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveRecordUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveRecordUseCase>(value),
    );
  }
}

String _$saveRecordUseCaseHash() => r'8607f992838233ff2889a9e6cd24ce21eb2ea1d1';

@ProviderFor(deleteRecordUseCase)
final deleteRecordUseCaseProvider = DeleteRecordUseCaseProvider._();

final class DeleteRecordUseCaseProvider
    extends
        $FunctionalProvider<
          DeleteRecordUseCase,
          DeleteRecordUseCase,
          DeleteRecordUseCase
        >
    with $Provider<DeleteRecordUseCase> {
  DeleteRecordUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteRecordUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteRecordUseCaseHash();

  @$internal
  @override
  $ProviderElement<DeleteRecordUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeleteRecordUseCase create(Ref ref) {
    return deleteRecordUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeleteRecordUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeleteRecordUseCase>(value),
    );
  }
}

String _$deleteRecordUseCaseHash() =>
    r'41b38b60d6277c053fbe23dbc8f059e4500c01f0';

@ProviderFor(getRecordUseCase)
final getRecordUseCaseProvider = GetRecordUseCaseProvider._();

final class GetRecordUseCaseProvider
    extends
        $FunctionalProvider<
          GetRecordUseCase,
          GetRecordUseCase,
          GetRecordUseCase
        >
    with $Provider<GetRecordUseCase> {
  GetRecordUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getRecordUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getRecordUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetRecordUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetRecordUseCase create(Ref ref) {
    return getRecordUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetRecordUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetRecordUseCase>(value),
    );
  }
}

String _$getRecordUseCaseHash() => r'af867c9b1f3a11d16aca5e0562d6495de1cb41c4';

@ProviderFor(exportRecordsUseCase)
final exportRecordsUseCaseProvider = ExportRecordsUseCaseProvider._();

final class ExportRecordsUseCaseProvider
    extends
        $FunctionalProvider<
          ExportRecordsUseCase,
          ExportRecordsUseCase,
          ExportRecordsUseCase
        >
    with $Provider<ExportRecordsUseCase> {
  ExportRecordsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'exportRecordsUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exportRecordsUseCaseHash();

  @$internal
  @override
  $ProviderElement<ExportRecordsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ExportRecordsUseCase create(Ref ref) {
    return exportRecordsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExportRecordsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExportRecordsUseCase>(value),
    );
  }
}

String _$exportRecordsUseCaseHash() =>
    r'fbdfa7c5624679923a0b9f67139e08fedb859a5e';

@ProviderFor(countDocUsesUseCase)
final countDocUsesUseCaseProvider = CountDocUsesUseCaseProvider._();

final class CountDocUsesUseCaseProvider
    extends
        $FunctionalProvider<
          CountDocUsesUseCase,
          CountDocUsesUseCase,
          CountDocUsesUseCase
        >
    with $Provider<CountDocUsesUseCase> {
  CountDocUsesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'countDocUsesUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$countDocUsesUseCaseHash();

  @$internal
  @override
  $ProviderElement<CountDocUsesUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CountDocUsesUseCase create(Ref ref) {
    return countDocUsesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CountDocUsesUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CountDocUsesUseCase>(value),
    );
  }
}

String _$countDocUsesUseCaseHash() =>
    r'34c97a766dc60fda9cbc34ec7e433952f61c8383';

@ProviderFor(pendingCount)
final pendingCountProvider = PendingCountProvider._();

final class PendingCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  PendingCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pendingCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingCountHash();

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    return pendingCount(ref);
  }
}

String _$pendingCountHash() => r'68a5791571008fadc01c12e6f14e6c3f87a6ba4b';

@ProviderFor(recordList)
final recordListProvider = RecordListFamily._();

final class RecordListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<RecordSummary>>,
          List<RecordSummary>,
          Stream<List<RecordSummary>>
        >
    with
        $FutureModifier<List<RecordSummary>>,
        $StreamProvider<List<RecordSummary>> {
  RecordListProvider._({
    required RecordListFamily super.from,
    required (RecordTab, RecordFilters) super.argument,
  }) : super(
         retry: null,
         name: r'recordListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$recordListHash();

  @override
  String toString() {
    return r'recordListProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<List<RecordSummary>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<RecordSummary>> create(Ref ref) {
    final argument = this.argument as (RecordTab, RecordFilters);
    return recordList(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is RecordListProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recordListHash() => r'df153da3d454a901fa998b9fdee973d4088d9c74';

final class RecordListFamily extends $Family
    with
        $FunctionalFamilyOverride<
          Stream<List<RecordSummary>>,
          (RecordTab, RecordFilters)
        > {
  RecordListFamily._()
    : super(
        retry: null,
        name: r'recordListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RecordListProvider call(RecordTab tab, RecordFilters filters) =>
      RecordListProvider._(argument: (tab, filters), from: this);

  @override
  String toString() => r'recordListProvider';
}

@ProviderFor(recordDetail)
final recordDetailProvider = RecordDetailFamily._();

final class RecordDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<AidRecord?>,
          AidRecord?,
          FutureOr<AidRecord?>
        >
    with $FutureModifier<AidRecord?>, $FutureProvider<AidRecord?> {
  RecordDetailProvider._({
    required RecordDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'recordDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$recordDetailHash();

  @override
  String toString() {
    return r'recordDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AidRecord?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<AidRecord?> create(Ref ref) {
    final argument = this.argument as String;
    return recordDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RecordDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recordDetailHash() => r'31bf1816912f9cb5cf13b4bb6d8a1d8e1c5726cb';

final class RecordDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AidRecord?>, String> {
  RecordDetailFamily._()
    : super(
        retry: null,
        name: r'recordDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RecordDetailProvider call(String id) =>
      RecordDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'recordDetailProvider';
}

@ProviderFor(recordSummary)
final recordSummaryProvider = RecordSummaryFamily._();

final class RecordSummaryProvider
    extends
        $FunctionalProvider<
          AsyncValue<RecordSummary?>,
          RecordSummary?,
          FutureOr<RecordSummary?>
        >
    with $FutureModifier<RecordSummary?>, $FutureProvider<RecordSummary?> {
  RecordSummaryProvider._({
    required RecordSummaryFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'recordSummaryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$recordSummaryHash();

  @override
  String toString() {
    return r'recordSummaryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<RecordSummary?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<RecordSummary?> create(Ref ref) {
    final argument = this.argument as String;
    return recordSummary(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RecordSummaryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recordSummaryHash() => r'7747327eca324040df98be42bb1ee86b2b577cb5';

final class RecordSummaryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<RecordSummary?>, String> {
  RecordSummaryFamily._()
    : super(
        retry: null,
        name: r'recordSummaryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RecordSummaryProvider call(String id) =>
      RecordSummaryProvider._(argument: id, from: this);

  @override
  String toString() => r'recordSummaryProvider';
}

/// Filtros de la pantalla "Mis registros" (compartidos por ambas pestañas).

@ProviderFor(RecordFiltersController)
final recordFiltersControllerProvider = RecordFiltersControllerProvider._();

/// Filtros de la pantalla "Mis registros" (compartidos por ambas pestañas).
final class RecordFiltersControllerProvider
    extends $NotifierProvider<RecordFiltersController, RecordFilters> {
  /// Filtros de la pantalla "Mis registros" (compartidos por ambas pestañas).
  RecordFiltersControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recordFiltersControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recordFiltersControllerHash();

  @$internal
  @override
  RecordFiltersController create() => RecordFiltersController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecordFilters value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecordFilters>(value),
    );
  }
}

String _$recordFiltersControllerHash() =>
    r'786c027f84a7b9a3f191a34d37b494c130bb8023';

/// Filtros de la pantalla "Mis registros" (compartidos por ambas pestañas).

abstract class _$RecordFiltersController extends $Notifier<RecordFilters> {
  RecordFilters build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<RecordFilters, RecordFilters>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RecordFilters, RecordFilters>,
              RecordFilters,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(draftUseCases)
final draftUseCasesProvider = DraftUseCasesProvider._();

final class DraftUseCasesProvider
    extends $FunctionalProvider<DraftUseCases, DraftUseCases, DraftUseCases>
    with $Provider<DraftUseCases> {
  DraftUseCasesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'draftUseCasesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$draftUseCasesHash();

  @$internal
  @override
  $ProviderElement<DraftUseCases> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DraftUseCases create(Ref ref) {
    return draftUseCases(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DraftUseCases value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DraftUseCases>(value),
    );
  }
}

String _$draftUseCasesHash() => r'c6e6bac393e11dc558368cc1ee88025e9e2c44fb';

@ProviderFor(captureLocationUseCase)
final captureLocationUseCaseProvider = CaptureLocationUseCaseProvider._();

final class CaptureLocationUseCaseProvider
    extends
        $FunctionalProvider<
          CaptureLocationUseCase,
          CaptureLocationUseCase,
          CaptureLocationUseCase
        >
    with $Provider<CaptureLocationUseCase> {
  CaptureLocationUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'captureLocationUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$captureLocationUseCaseHash();

  @$internal
  @override
  $ProviderElement<CaptureLocationUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CaptureLocationUseCase create(Ref ref) {
    return captureLocationUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CaptureLocationUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CaptureLocationUseCase>(value),
    );
  }
}

String _$captureLocationUseCaseHash() =>
    r'd480b3b6221ed5637e2ff0a14798ada1dbcbf083';

/// Nombre de quien registra. El feature `device` lo guarda; `app/` lo conecta (sobrescribe este provider).

@ProviderFor(registradorName)
final registradorNameProvider = RegistradorNameProvider._();

/// Nombre de quien registra. El feature `device` lo guarda; `app/` lo conecta (sobrescribe este provider).

final class RegistradorNameProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  /// Nombre de quien registra. El feature `device` lo guarda; `app/` lo conecta (sobrescribe este provider).
  RegistradorNameProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registradorNameProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registradorNameHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return registradorName(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$registradorNameHash() => r'1643a0ac20d34619496897e32ac1117d238976a0';

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(adminUseCases)
final adminUseCasesProvider = AdminUseCasesProvider._();

final class AdminUseCasesProvider
    extends $FunctionalProvider<AdminUseCases, AdminUseCases, AdminUseCases>
    with $Provider<AdminUseCases> {
  AdminUseCasesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminUseCasesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminUseCasesHash();

  @$internal
  @override
  $ProviderElement<AdminUseCases> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AdminUseCases create(Ref ref) {
    return adminUseCases(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminUseCases value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminUseCases>(value),
    );
  }
}

String _$adminUseCasesHash() => r'080c822db56ecb4186e8597ad4ac8584ec581bb0';

/// Token inicial (leido en `bootstrap()`); el router lo usa para decidir si pide iniciar sesion.

@ProviderFor(initialAdminToken)
final initialAdminTokenProvider = InitialAdminTokenProvider._();

/// Token inicial (leido en `bootstrap()`); el router lo usa para decidir si pide iniciar sesion.

final class InitialAdminTokenProvider
    extends $FunctionalProvider<String?, String?, String?>
    with $Provider<String?> {
  /// Token inicial (leido en `bootstrap()`); el router lo usa para decidir si pide iniciar sesion.
  InitialAdminTokenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'initialAdminTokenProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$initialAdminTokenHash();

  @$internal
  @override
  $ProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String? create(Ref ref) {
    return initialAdminToken(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$initialAdminTokenHash() => r'15da1f6ab5038ebe34987736f59aaf865bd9a6c4';

@ProviderFor(AdminSession)
final adminSessionProvider = AdminSessionProvider._();

final class AdminSessionProvider extends $NotifierProvider<AdminSession, bool> {
  AdminSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminSessionHash();

  @$internal
  @override
  AdminSession create() => AdminSession();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$adminSessionHash() => r'ff994ea942a112f86f22f90fd702b40489b512a6';

abstract class _$AdminSession extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Filtros compartidos por Resumen, Registros y Repetidos.

@ProviderFor(AdminFiltersController)
final adminFiltersControllerProvider = AdminFiltersControllerProvider._();

/// Filtros compartidos por Resumen, Registros y Repetidos.
final class AdminFiltersControllerProvider
    extends $NotifierProvider<AdminFiltersController, AdminFilters> {
  /// Filtros compartidos por Resumen, Registros y Repetidos.
  AdminFiltersControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminFiltersControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminFiltersControllerHash();

  @$internal
  @override
  AdminFiltersController create() => AdminFiltersController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminFilters value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminFilters>(value),
    );
  }
}

String _$adminFiltersControllerHash() =>
    r'b63567eb2a09dcc7c8c3498cf02b2c6b5c85e3e5';

/// Filtros compartidos por Resumen, Registros y Repetidos.

abstract class _$AdminFiltersController extends $Notifier<AdminFilters> {
  AdminFilters build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AdminFilters, AdminFilters>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AdminFilters, AdminFilters>,
              AdminFilters,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(adminStats)
final adminStatsProvider = AdminStatsFamily._();

final class AdminStatsProvider
    extends
        $FunctionalProvider<
          AsyncValue<AdminStats>,
          AdminStats,
          FutureOr<AdminStats>
        >
    with $FutureModifier<AdminStats>, $FutureProvider<AdminStats> {
  AdminStatsProvider._({
    required AdminStatsFamily super.from,
    required AdminFilters super.argument,
  }) : super(
         retry: null,
         name: r'adminStatsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminStatsHash();

  @override
  String toString() {
    return r'adminStatsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AdminStats> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<AdminStats> create(Ref ref) {
    final argument = this.argument as AdminFilters;
    return adminStats(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminStatsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminStatsHash() => r'af427f8d009fdd52300b4703ed2573aa4d9a2a5d';

final class AdminStatsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AdminStats>, AdminFilters> {
  AdminStatsFamily._()
    : super(
        retry: null,
        name: r'adminStatsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdminStatsProvider call(AdminFilters filters) =>
      AdminStatsProvider._(argument: filters, from: this);

  @override
  String toString() => r'adminStatsProvider';
}

@ProviderFor(adminRecords)
final adminRecordsProvider = AdminRecordsFamily._();

final class AdminRecordsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Paged<AdminRecordRow>>,
          Paged<AdminRecordRow>,
          FutureOr<Paged<AdminRecordRow>>
        >
    with
        $FutureModifier<Paged<AdminRecordRow>>,
        $FutureProvider<Paged<AdminRecordRow>> {
  AdminRecordsProvider._({
    required AdminRecordsFamily super.from,
    required (AdminFilters, int) super.argument,
  }) : super(
         retry: null,
         name: r'adminRecordsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminRecordsHash();

  @override
  String toString() {
    return r'adminRecordsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<Paged<AdminRecordRow>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Paged<AdminRecordRow>> create(Ref ref) {
    final argument = this.argument as (AdminFilters, int);
    return adminRecords(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminRecordsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminRecordsHash() => r'5de76a2f9d0ce2c2dda1ff2cb8aa7359cbeda4ca';

final class AdminRecordsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Paged<AdminRecordRow>>,
          (AdminFilters, int)
        > {
  AdminRecordsFamily._()
    : super(
        retry: null,
        name: r'adminRecordsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdminRecordsProvider call(AdminFilters filters, int page) =>
      AdminRecordsProvider._(argument: (filters, page), from: this);

  @override
  String toString() => r'adminRecordsProvider';
}

@ProviderFor(adminRecord)
final adminRecordProvider = AdminRecordFamily._();

final class AdminRecordProvider
    extends
        $FunctionalProvider<
          AsyncValue<AdminRecordDetail>,
          AdminRecordDetail,
          FutureOr<AdminRecordDetail>
        >
    with
        $FutureModifier<AdminRecordDetail>,
        $FutureProvider<AdminRecordDetail> {
  AdminRecordProvider._({
    required AdminRecordFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'adminRecordProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminRecordHash();

  @override
  String toString() {
    return r'adminRecordProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<AdminRecordDetail> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AdminRecordDetail> create(Ref ref) {
    final argument = this.argument as String;
    return adminRecord(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminRecordProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminRecordHash() => r'09b6e7b59c4689c713d91e3131c858212ec6492d';

final class AdminRecordFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<AdminRecordDetail>, String> {
  AdminRecordFamily._()
    : super(
        retry: null,
        name: r'adminRecordProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdminRecordProvider call(String id) =>
      AdminRecordProvider._(argument: id, from: this);

  @override
  String toString() => r'adminRecordProvider';
}

@ProviderFor(adminDuplicates)
final adminDuplicatesProvider = AdminDuplicatesFamily._();

final class AdminDuplicatesProvider
    extends
        $FunctionalProvider<
          AsyncValue<Paged<DuplicateRow>>,
          Paged<DuplicateRow>,
          FutureOr<Paged<DuplicateRow>>
        >
    with
        $FutureModifier<Paged<DuplicateRow>>,
        $FutureProvider<Paged<DuplicateRow>> {
  AdminDuplicatesProvider._({
    required AdminDuplicatesFamily super.from,
    required (AdminFilters, int, bool) super.argument,
  }) : super(
         retry: null,
         name: r'adminDuplicatesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminDuplicatesHash();

  @override
  String toString() {
    return r'adminDuplicatesProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<Paged<DuplicateRow>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Paged<DuplicateRow>> create(Ref ref) {
    final argument = this.argument as (AdminFilters, int, bool);
    return adminDuplicates(ref, argument.$1, argument.$2, argument.$3);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminDuplicatesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminDuplicatesHash() => r'3d35d0bf003172497b9f89800d364ccd637b1571';

final class AdminDuplicatesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Paged<DuplicateRow>>,
          (AdminFilters, int, bool)
        > {
  AdminDuplicatesFamily._()
    : super(
        retry: null,
        name: r'adminDuplicatesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdminDuplicatesProvider call(
    AdminFilters filters,
    int page,
    bool soloAyuda,
  ) => AdminDuplicatesProvider._(
    argument: (filters, page, soloAyuda),
    from: this,
  );

  @override
  String toString() => r'adminDuplicatesProvider';
}

@ProviderFor(adminHistory)
final adminHistoryProvider = AdminHistoryFamily._();

final class AdminHistoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<HistoryItem>>,
          List<HistoryItem>,
          FutureOr<List<HistoryItem>>
        >
    with
        $FutureModifier<List<HistoryItem>>,
        $FutureProvider<List<HistoryItem>> {
  AdminHistoryProvider._({
    required AdminHistoryFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'adminHistoryProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$adminHistoryHash();

  @override
  String toString() {
    return r'adminHistoryProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<HistoryItem>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<HistoryItem>> create(Ref ref) {
    final argument = this.argument as (String, String);
    return adminHistory(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is AdminHistoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$adminHistoryHash() => r'f073b57b279d3d223ac2f65aac89914c878e6b24';

final class AdminHistoryFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<HistoryItem>>,
          (String, String)
        > {
  AdminHistoryFamily._()
    : super(
        retry: null,
        name: r'adminHistoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AdminHistoryProvider call(String docTipo, String docNum) =>
      AdminHistoryProvider._(argument: (docTipo, docNum), from: this);

  @override
  String toString() => r'adminHistoryProvider';
}

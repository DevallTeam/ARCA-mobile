// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Copia (una vez) los archivos del mapa a la carpeta de la app.

@ProviderFor(mapFiles)
final mapFilesProvider = MapFilesProvider._();

/// Copia (una vez) los archivos del mapa a la carpeta de la app.

final class MapFilesProvider
    extends
        $FunctionalProvider<AsyncValue<MapFiles>, MapFiles, FutureOr<MapFiles>>
    with $FutureModifier<MapFiles>, $FutureProvider<MapFiles> {
  /// Copia (una vez) los archivos del mapa a la carpeta de la app.
  MapFilesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mapFilesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mapFilesHash();

  @$internal
  @override
  $FutureProviderElement<MapFiles> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<MapFiles> create(Ref ref) {
    return mapFiles(ref);
  }
}

String _$mapFilesHash() => r'2374ef2a0c0ac5bcbfba99f0e0265612c3b7c550';

/// Teselas vectoriales de Manabi desde el archivo local: no usa internet.

@ProviderFor(mapTiles)
final mapTilesProvider = MapTilesProvider._();

/// Teselas vectoriales de Manabi desde el archivo local: no usa internet.

final class MapTilesProvider
    extends
        $FunctionalProvider<
          AsyncValue<PmTilesVectorTileProvider>,
          PmTilesVectorTileProvider,
          FutureOr<PmTilesVectorTileProvider>
        >
    with
        $FutureModifier<PmTilesVectorTileProvider>,
        $FutureProvider<PmTilesVectorTileProvider> {
  /// Teselas vectoriales de Manabi desde el archivo local: no usa internet.
  MapTilesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mapTilesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mapTilesHash();

  @$internal
  @override
  $FutureProviderElement<PmTilesVectorTileProvider> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PmTilesVectorTileProvider> create(Ref ref) {
    return mapTiles(ref);
  }
}

String _$mapTilesHash() => r'3060a6625bba25ff45feced23fec3aee74d5d6dc';

@ProviderFor(placeSearch)
final placeSearchProvider = PlaceSearchProvider._();

final class PlaceSearchProvider
    extends
        $FunctionalProvider<
          AsyncValue<PlaceSearch>,
          PlaceSearch,
          FutureOr<PlaceSearch>
        >
    with $FutureModifier<PlaceSearch>, $FutureProvider<PlaceSearch> {
  PlaceSearchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'placeSearchProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$placeSearchHash();

  @$internal
  @override
  $FutureProviderElement<PlaceSearch> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PlaceSearch> create(Ref ref) {
    return placeSearch(ref);
  }
}

String _$placeSearchHash() => r'be939039497612c61812595bd1a162ec1648cc77';

/// Resultados para el texto escrito (vacio si tiene menos de 2 letras).

@ProviderFor(placeResults)
final placeResultsProvider = PlaceResultsFamily._();

/// Resultados para el texto escrito (vacio si tiene menos de 2 letras).

final class PlaceResultsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Place>>,
          List<Place>,
          FutureOr<List<Place>>
        >
    with $FutureModifier<List<Place>>, $FutureProvider<List<Place>> {
  /// Resultados para el texto escrito (vacio si tiene menos de 2 letras).
  PlaceResultsProvider._({
    required PlaceResultsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'placeResultsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$placeResultsHash();

  @override
  String toString() {
    return r'placeResultsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Place>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Place>> create(Ref ref) {
    final argument = this.argument as String;
    return placeResults(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PlaceResultsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$placeResultsHash() => r'c8b69799cef43c95ab945e92d44731958115803f';

/// Resultados para el texto escrito (vacio si tiene menos de 2 letras).

final class PlaceResultsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Place>>, String> {
  PlaceResultsFamily._()
    : super(
        retry: null,
        name: r'placeResultsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Resultados para el texto escrito (vacio si tiene menos de 2 letras).

  PlaceResultsProvider call(String query) =>
      PlaceResultsProvider._(argument: query, from: this);

  @override
  String toString() => r'placeResultsProvider';
}

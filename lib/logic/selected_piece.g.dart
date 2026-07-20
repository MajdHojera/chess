// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_piece.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SelectedIndexNotifier)
final selectedIndexProvider = SelectedIndexNotifierProvider._();

final class SelectedIndexNotifierProvider
    extends $NotifierProvider<SelectedIndexNotifier, int?> {
  SelectedIndexNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedIndexProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedIndexNotifierHash();

  @$internal
  @override
  SelectedIndexNotifier create() => SelectedIndexNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int?>(value),
    );
  }
}

String _$selectedIndexNotifierHash() =>
    r'eeb19718a78c0a056378c7ce384cd7e7afd9a566';

abstract class _$SelectedIndexNotifier extends $Notifier<int?> {
  int? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int?, int?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int?, int?>,
              int?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(selectedPieceLegalMoves)
final selectedPieceLegalMovesProvider = SelectedPieceLegalMovesProvider._();

final class SelectedPieceLegalMovesProvider
    extends $FunctionalProvider<List<int>, List<int>, List<int>>
    with $Provider<List<int>> {
  SelectedPieceLegalMovesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedPieceLegalMovesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedPieceLegalMovesHash();

  @$internal
  @override
  $ProviderElement<List<int>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<int> create(Ref ref) {
    return selectedPieceLegalMoves(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<int> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<int>>(value),
    );
  }
}

String _$selectedPieceLegalMovesHash() =>
    r'e3ea10506cc7d66e064d847b9660968aeca7df86';

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_board.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BoardNotifier)
final boardProvider = BoardNotifierProvider._();

final class BoardNotifierProvider
    extends $NotifierProvider<BoardNotifier, Board> {
  BoardNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'boardProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$boardNotifierHash();

  @$internal
  @override
  BoardNotifier create() => BoardNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Board value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Board>(value),
    );
  }
}

String _$boardNotifierHash() => r'2fd703d851cc63eada2be2a34a17560bf634a108';

abstract class _$BoardNotifier extends $Notifier<Board> {
  Board build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Board, Board>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Board, Board>,
              Board,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

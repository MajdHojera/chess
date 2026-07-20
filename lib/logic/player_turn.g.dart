// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_turn.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PlayerTurnNotifier)
final playerTurnProvider = PlayerTurnNotifierProvider._();

final class PlayerTurnNotifierProvider
    extends $NotifierProvider<PlayerTurnNotifier, PieceColor> {
  PlayerTurnNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playerTurnProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playerTurnNotifierHash();

  @$internal
  @override
  PlayerTurnNotifier create() => PlayerTurnNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PieceColor value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PieceColor>(value),
    );
  }
}

String _$playerTurnNotifierHash() =>
    r'c6e7fbf59792b9a4af9327316f75d92db2406731';

abstract class _$PlayerTurnNotifier extends $Notifier<PieceColor> {
  PieceColor build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PieceColor, PieceColor>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PieceColor, PieceColor>,
              PieceColor,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

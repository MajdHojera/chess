// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pawn_promotion.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PawnPromotionPrompt)
final pawnPromotionPromptProvider = PawnPromotionPromptProvider._();

final class PawnPromotionPromptProvider
    extends $NotifierProvider<PawnPromotionPrompt, Pawn?> {
  PawnPromotionPromptProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pawnPromotionPromptProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pawnPromotionPromptHash();

  @$internal
  @override
  PawnPromotionPrompt create() => PawnPromotionPrompt();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Pawn? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Pawn?>(value),
    );
  }
}

String _$pawnPromotionPromptHash() =>
    r'd3a08ef0609b0481bc056d861b2a24bd03f6e312';

abstract class _$PawnPromotionPrompt extends $Notifier<Pawn?> {
  Pawn? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Pawn?, Pawn?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Pawn?, Pawn?>,
              Pawn?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

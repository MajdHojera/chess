// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkmate.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(isCheckmate)
final isCheckmateProvider = IsCheckmateFamily._();

final class IsCheckmateProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  IsCheckmateProvider._({
    required IsCheckmateFamily super.from,
    required PieceColor super.argument,
  }) : super(
         retry: null,
         name: r'isCheckmateProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$isCheckmateHash();

  @override
  String toString() {
    return r'isCheckmateProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    final argument = this.argument as PieceColor;
    return isCheckmate(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is IsCheckmateProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$isCheckmateHash() => r'bf8d85222dba8fc08ed0ebf80ad6dcc2535ab37a';

final class IsCheckmateFamily extends $Family
    with $FunctionalFamilyOverride<bool, PieceColor> {
  IsCheckmateFamily._()
    : super(
        retry: null,
        name: r'isCheckmateProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  IsCheckmateProvider call(PieceColor color) =>
      IsCheckmateProvider._(argument: color, from: this);

  @override
  String toString() => r'isCheckmateProvider';
}

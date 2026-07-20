import 'package:chess_board/widgets/piece.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'player_turn.g.dart';

@riverpod
class PlayerTurnNotifier extends _$PlayerTurnNotifier {
  @override
  PieceColor build() => PieceColor.white;

  void toggle() => state = state.opponent();
}

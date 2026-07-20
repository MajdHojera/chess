

import 'package:chess_board/widgets/game_board.dart';
import 'package:chess_board/widgets/piece.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'checkmate.g.dart';

@riverpod
bool isCheckmate(Ref ref, PieceColor color) {
  final board = ref.watch(boardProvider);
  final isInCheck = board.isKingInCheck(color);
  final legalMoves = board.legalMovesByColor(color);
  final isCheckmate = isInCheck && legalMoves.isEmpty;
  return isCheckmate;
}
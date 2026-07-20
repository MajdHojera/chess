import 'package:chess_board/logic/player_turn.dart';
import 'package:chess_board/widgets/game_board.dart';
import 'package:chess_board/widgets/piece.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'selected_piece.g.dart';

@riverpod
class SelectedIndexNotifier extends _$SelectedIndexNotifier {
  @override
  int? build() {
    return null;
  }

  void selectIndex(int index) {
    if (state == index) {
      clearSelection();
    } else {
      state = index;
    }
  }

  void clearSelection() {
    state = null;
  }
}

List<int> legalMovesFor(
  Board board,
  int selectedIndex, {
  bool demoMove = false,
}) {
  final selectedPiece = board.pieceByIndex(selectedIndex);
  if (selectedPiece == null) return const [];
  List<int> squares = [];
  if (selectedPiece is Rook) {
    squares += board.file(selectedIndex);
    squares += board.rank(selectedIndex);
  }

  if (selectedPiece is Bishop) {
    squares += board.diagonals(selectedIndex);
  }

  if (selectedPiece is Queen) {
    squares += board.diagonals(selectedIndex);
    squares += board.rank(selectedIndex);
    squares += board.file(selectedIndex);
  }

  if (selectedPiece is Knight) {
    squares += board.lMove(selectedIndex);
  }

  if (selectedPiece is King) {
    squares += board.oneMoveAllDirections(selectedIndex);
    if (!demoMove) {
      squares += board.castling(selectedIndex);
    }
  }

  if (selectedPiece is Pawn) {
    squares += board.pawnMoves(selectedIndex);
  }

  squares.removeWhere(
    (squareIndex) =>
        squareIndex == selectedIndex ||
        board.pieceByIndex(squareIndex)?.color == selectedPiece.color,
  );

  if (!demoMove) {
    squares.removeWhere((squareIndex) {
      return board
          .withMove(selectedIndex, squareIndex)
          .isKingInCheck(selectedPiece.color);
    });
  }

  return squares.toList();
}

@riverpod
List<int> selectedPieceLegalMoves(Ref ref) {
  final board = ref.watch(boardProvider);
  final playerTurn = ref.watch(playerTurnProvider);

  final selectedIndex = ref.watch(selectedIndexProvider);
  if (selectedIndex == null) return List.empty();
  if (board.pieceByIndex(selectedIndex)?.color != playerTurn)
    return List.empty();
  return legalMovesFor(board, selectedIndex);
}

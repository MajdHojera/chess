import 'dart:math';

import 'package:chess_board/logic/pawn_promotion.dart';
import 'package:chess_board/logic/player_turn.dart';
import 'package:chess_board/logic/selected_piece.dart';
import 'package:chess_board/widgets/Square.dart';
import 'package:chess_board/widgets/piece.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'game_board.g.dart';

class GameBoard extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(pawnPromotionPromptProvider, (previous, next) {
      if (next != null) showCustomDialog(context, ref, next);
    });

    final playerTurn = ref.watch(playerTurnProvider);
    return GridView.builder(
      itemCount: 64,
      // reverse: playerTurn == PieceColor.black,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 8,
      ),
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Square(index);
      },
    );
  }
}

class Board {
  Board(this.grid, this.enpassantTarget, this.enpassantVictim, this.moves);

  Board.from(Board board)
    : this(
        board.grid,
        board.enpassantTarget,
        board.enpassantVictim,
        board.moves,
      );

  final List<List<Piece?>> grid;
  final List<int> moves;

  final int? enpassantTarget;
  final int? enpassantVictim;

  Piece? pieceByIndex(int index) {
    var rank = rankNumber(index);
    var file = fileNumber(index);
    return grid[rank][file];
  }

  int? kingPositionByColor(PieceColor color) {
    var kingPosition = squares().firstWhere((index) {
      final piece = pieceByIndex(index);
      return piece is King && piece.color == color;
    }, orElse: () => -1);
    return kingPosition == -1 ? null : kingPosition;
  }

  List<int> legalMovesByColor(PieceColor color, {bool demoMoves = false}) {
    final piecesPositions = squares().where(
      (index) => pieceByIndex(index)?.color == color,
    );
    List<int> legalMoves = [];
    for (var piece in piecesPositions) {
      legalMoves.addAll(legalMovesFor(this, piece, demoMove: demoMoves));
    }
    return legalMoves;
  }

  bool isKingInCheck(PieceColor color) {
    final kingPosition = kingPositionByColor(color);
    final opponentLegalMoves = legalMovesByColor(
      color.opponent(),
      demoMoves: true,
    );
    return opponentLegalMoves.contains(kingPosition);
  }

  int? pawnPromotingIndex() {
    for (final index in squares()) {
      final piece = pieceByIndex(index);
      if (piece is! Pawn) continue;
      final rank = rankNumber(index);
      if (rank == 0 && piece.color == PieceColor.white) return index;
      if (rank == 7 && piece.color == PieceColor.black) return index;
    }
    return null;
  }

  int? indexByGridData(int rank, int file) {
    var index = (rank * 8) + file;
    if (index < 0 || index > 63) return null;
    return index;
  }

  int fileNumber(int index) {
    return index % 8;
  }

  int rankNumber(int index) {
    return index ~/ 8;
  }

  List<int> ray(
    int index,
    int rankStep,
    int fileStep, {
    int amount = 7,
    bool captures = true,
    bool moves = true,
  }) {
    final piece = pieceByIndex(index);
    final rank = rankNumber(index);
    final file = fileNumber(index);
    List<int> legalMoves = [];

    for (int i = 1; i <= amount; i++) {
      final nextRank = rank + (rankStep * i);
      final nextFile = file + (fileStep * i);
      if (nextRank < 0 || nextRank > 7) break;
      if (nextFile < 0 || nextFile > 7) break;

      final indexTo = indexByGridData(nextRank, nextFile);
      if (indexTo == null) break;

      final other = grid[nextRank][nextFile];
      if (other == null && moves) {
        legalMoves.add(indexTo);
        continue;
      }
      if (other != null && other.color != piece?.color && captures) {
        legalMoves.add(indexTo);
      }
      break;
    }

    return legalMoves;
  }

  List<int> up(int index, {int amount = 7, bool captures = true}) =>
      ray(index, 1, 0, amount: amount, captures: captures);

  List<int> down(int index, {int amount = 7, bool captures = true}) =>
      ray(index, -1, 0, amount: amount, captures: captures);

  List<int> right(int index, {int amount = 7, bool captures = true}) =>
      ray(index, 0, 1, amount: amount, captures: captures);

  List<int> left(int index, {int amount = 7, bool captures = true}) =>
      ray(index, 0, -1, amount: amount, captures: captures);

  List<int> upRight(int index, {int amount = 7, bool captures = true}) =>
      ray(index, 1, 1, amount: amount, captures: captures);

  List<int> upLeft(int index, {int amount = 7, bool captures = true}) =>
      ray(index, 1, -1, amount: amount, captures: captures);

  List<int> downRight(int index, {int amount = 7, bool captures = true}) =>
      ray(index, -1, 1, amount: amount, captures: captures);

  List<int> downLeft(int index, {int amount = 7, bool captures = true}) =>
      ray(index, -1, -1, amount: amount, captures: captures);

  List<int> lMove(int index) {
    return ray(index, 2, 1, amount: 1) +
        ray(index, -2, 1, amount: 1) +
        ray(index, 2, -1, amount: 1) +
        ray(index, -2, -1, amount: 1) +
        ray(index, 1, 2, amount: 1) +
        ray(index, -1, 2, amount: 1) +
        ray(index, 1, -2, amount: 1) +
        ray(index, -1, -2, amount: 1);
  }

  List<int> oneMoveAllDirections(int index) {
    return up(index, amount: 1) +
        down(index, amount: 1) +
        right(index, amount: 1) +
        left(index, amount: 1) +
        downLeft(index, amount: 1) +
        downRight(index, amount: 1) +
        upLeft(index, amount: 1) +
        upRight(index, amount: 1);
  }

  List<int> castling(int index) {
    final king = pieceByIndex(index);
    if (king is! King) return [];
    if (king.moves.isNotEmpty) return [];
    final rankNum = rankNumber(index);
    final rank = grid[rankNum];
    final rooks = rank.indexed.where(
      (piece) =>
          piece.$2 is Rook &&
          piece.$2!.color == king.color &&
          piece.$2!.moves.isEmpty,
    );
    final kingsRankIndex = rank.indexOf(king);
    if (rooks.isEmpty) return [];
    final opponentLegalMoves = legalMovesByColor(
      king.color.opponent(),
      demoMoves: true,
    );

    List<int> legalMoves = [];
    for (final rook in rooks) {
      final higherIndexRook = rook.$1 > kingsRankIndex;
      var isAllowed = true;
      for (
        int i = kingsRankIndex;
        higherIndexRook ? i < rook.$1 : i > rook.$1;
        higherIndexRook ? i++ : i--
      ) {
        final realIndex = indexByGridData(rankNum, i);
        if (realIndex == null) continue;
        if (opponentLegalMoves.contains(realIndex)) {
          isAllowed = false;
          break;
        }
        if (realIndex != index && pieceByIndex(realIndex) != null) {
          isAllowed = false;
          break;
        }
      }
      if (isAllowed) legalMoves.add(higherIndexRook ? index + 2 : index - 2);
    }

    return legalMoves;
  }

  List<int> file(int index) {
    return up(index) + down(index);
  }

  List<int> rank(int index) {
    return right(index) + left(index);
  }

  List<int> diagonals(int index) {
    return downLeft(index) + downRight(index) + upLeft(index) + upRight(index);
  }

  List<int> pawnMoves(int index) {
    var pawn = pieceByIndex(index);
    if (pawn is! Pawn) return List.empty();
    var pawnColorModifier = pawn.color == PieceColor.black ? 1 : -1;
    var legalMoves = ray(
      index,
      pawnColorModifier,
      0,
      amount: pawn.moves.isEmpty ? 2 : 1,
      captures: false,
    );
    var legalCaptures =
        ray(index, pawnColorModifier, 1, amount: 1, moves: false) +
        ray(index, pawnColorModifier, -1, amount: 1, moves: false);

    // enpassant
    var adjacentPieces =
        ray(index, 0, 1, amount: 1, moves: false) +
        ray(index, 0, -1, amount: 1, moves: false);
    if (adjacentPieces.contains(enpassantVictim) && enpassantTarget != null) {
      legalCaptures.add(enpassantTarget!);
    }

    return legalMoves + legalCaptures;
  }

  Board withMove(int indexFrom, int indexTo) {
    final newGrid = [
      for (final row in grid) [...row],
    ];
    newGrid[rankNumber(indexTo)][fileNumber(indexTo)] =
        newGrid[rankNumber(indexFrom)][fileNumber(indexFrom)];

    final int? newEnpassantTarget;
    final int? newEnpassantVictim;

    // en passant
    if (newGrid[rankNumber(indexTo)][fileNumber(indexTo)] is Pawn &&
        (indexTo - indexFrom).abs() == 16) {
      newEnpassantTarget = (indexFrom + indexTo) ~/ 2;
      newEnpassantVictim = indexTo;
    } else if (newGrid[rankNumber(indexTo)][fileNumber(indexTo)] is Pawn &&
        (indexTo == enpassantTarget) &&
        enpassantVictim != null) {
      newGrid[rankNumber(enpassantVictim!)][fileNumber(enpassantVictim!)] =
          null;
      newEnpassantTarget = null;
      newEnpassantVictim = null;
    } else {
      newEnpassantTarget = null;
      newEnpassantVictim = null;
    }

    newGrid[rankNumber(indexFrom)][fileNumber(indexFrom)] = null;

    // castling
    if (newGrid[rankNumber(indexTo)][fileNumber(indexTo)] is King &&
        (indexTo - indexFrom).abs() == 2) {
      final rank = grid[rankNumber(indexTo)];

      int file;

      int kingFile = fileNumber(indexFrom);

      if (indexFrom < indexTo) {
        file = rank.indexed
            .toList()
            .getRange(kingFile, rank.length)
            .firstWhere((piece) => piece.$2 is Rook)
            .$1;
      } else {
        file = rank.indexed
            .toList()
            .getRange(0, kingFile)
            .lastWhere((piece) => piece.$2 is Rook)
            .$1;
      }
      newGrid[rankNumber(indexTo)][fileNumber(
            indexFrom < indexTo ? indexTo - 1 : indexTo + 1,
          )] =
          newGrid[rankNumber(indexTo)][fileNumber(file)];
      newGrid[rankNumber(indexTo)][fileNumber(file)] = null;
    }

    return Board(newGrid, newEnpassantTarget, newEnpassantVictim, moves);
  }
}

@riverpod
class BoardNotifier extends _$BoardNotifier {
  @override
  Board build() {
    return Board(initialChessPosition(), null, null, []);
  }

  void moveSelectedPiece(int to) {
    final index = ref.read(selectedIndexProvider);
    if (index == null) return;
    final selectedPieceLegalMoves = legalMovesFor(state, index);
    if (!selectedPieceLegalMoves.contains(to)) return;
    final piece = state.pieceByIndex(index);
    final destinationPiece = state.pieceByIndex(to);
    if (piece?.color == destinationPiece?.color) return;
    state = state.withMove(index, to);
    state.pieceByIndex(to)!.addMove(to);
    ref.read(selectedIndexProvider.notifier).clearSelection();
    ref.read(playerTurnProvider.notifier).toggle();
  }

  void promotePawn(Piece to) {
    final index = state.pawnPromotingIndex();
    if (index == null) return;
    final newGrid = [
      for (final row in state.grid) [...row],
    ];
    newGrid[state.rankNumber(index)][state.fileNumber(index)] = to;
    state = Board(
      newGrid,
      state.enpassantTarget,
      state.enpassantVictim,
      state.moves,
    );
  }
}

/// En passant test position, set up *before* the double push.
/// Black to play e7-e5; white can then answer d5xe6 en passant.
/// Grid row 0 is rank 8, row 7 is rank 1; file a is 0, file h is 7.
List<List<Piece?>> customChessPosition() {
  final chessPosition = emptyChessPosition();

  // rank 8
  chessPosition[0][0] = King(PieceColor.black); // a8
  chessPosition[0][1] = Bishop(PieceColor.black); // b8
  // rank 7
  chessPosition[1][0] = Pawn(PieceColor.black); // a7
  chessPosition[1][4] = Pawn(PieceColor.black); // e7 - the pawn that pushes
  // rank 6
  chessPosition[2][5] = Pawn(PieceColor.black); // f6
  // rank 5
  chessPosition[3][2] = Rook(PieceColor.white); // c5
  chessPosition[3][3] = Pawn(PieceColor.white); // d5 - the capturing pawn
  chessPosition[3][5] = Pawn(PieceColor.black)..moves = [13]; // f5
  // rank 4
  chessPosition[4][2] = Rook(PieceColor.white); // c4
  chessPosition[4][3] = King(PieceColor.white); // d4
  // rank 3
  chessPosition[5][2] = Bishop(PieceColor.white); // c3
  chessPosition[5][3] = Pawn(PieceColor.white); // d3
  chessPosition[5][4] = Pawn(PieceColor.white); // e3
  // rank 2
  chessPosition[6][6] = Bishop(PieceColor.white); // g2

  return chessPosition;
}

List<List<Piece?>> emptyChessPosition() {
  return List.generate(8, (_) => List.generate(8, (_) => null));
}

List<List<Piece?>> initialChessPosition() {
  final chessPosition = emptyChessPosition();
  chessPosition[0] = _piecesRow(PieceColor.black);
  chessPosition[1] = _pawnRow(PieceColor.black);
  chessPosition[6] = _pawnRow(PieceColor.white);
  chessPosition[7] = _piecesRow(PieceColor.white);
  return chessPosition;
}

List<Piece?> _piecesRow(PieceColor color) {
  List<Piece?> minorPieces = [Rook(color), Knight(color), Bishop(color)];
  final row =
      minorPieces + [Queen(color), King(color)] + minorPieces.reversed.toList();
  return row;
}

List<Pawn> _pawnRow(PieceColor color) {
  return List.generate(8, (_) => Pawn(color));
}

List<Piece?> _emptyRow() {
  return List.generate(8, (_) => null);
}

List<int> squares() {
  return List.generate(64, (index) => index);
}

import 'package:chess_board/logic/selected_piece.dart';
import 'package:chess_board/widgets/game_board.dart';
import 'package:chess_board/widgets/legal_move_indicator.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'piece.dart';

enum SquareColor {
  dark(Color.fromARGB(155, 150, 77, 34)),
  light(Color.fromARGB(155, 223, 220, 151));

  const SquareColor(this.color);
  final Color color;
}

class Square extends ConsumerWidget {
  Square(this.index);
  final int index;
  late final SquareColor color = fromIndex(index);

  static fromIndex(int index) {
    final row = index ~/ 8;
    final column = index - (row * 8);
    final rowModifier = row % 2 == 0 ? 0 : 1;
    return (column + rowModifier) % 2 == 0
        ? SquareColor.light
        : SquareColor.dark;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final board = ref.watch(boardProvider);
    final piece = board.pieceByIndex(index);
    final legalMoves = ref.watch(selectedPieceLegalMovesProvider);
    final isCurrentSquareLegalMove = legalMoves.contains(index);
    return GestureDetector(
      onTap: () => {
        if(isCurrentSquareLegalMove) {
          ref.read(boardProvider.notifier).moveSelectedPiece(index)
        }else {
          ref.read(selectedIndexProvider.notifier).selectIndex(index)
        }
      },
      child: ColoredBox(
        color: color.color,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (piece != null) piece,
            if (isCurrentSquareLegalMove)
              piece == null ? LegalMoveIndicator() : CaptureIndicator(),
          ],
        ),
      ),
    );
  }
}

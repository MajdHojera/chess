import 'package:chess_board/logic/checkmate.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

enum PieceColor {
  white, black;

  PieceColor opponent() {
    return this == white ? black : white;
  }
}

sealed class Piece extends ConsumerWidget {
  final PieceColor color;
  Piece(this.color);

  List<int> moves = List.empty(growable: true);

  void addMove(int index) {
    moves.add(index);
  }
}


class King extends Piece {
  King(super.color);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCheckmate = ref.watch(isCheckmateProvider(color));
    final image = color == PieceColor.white ? Image.asset("assets/white-king.png") : Image.asset("assets/black-king.png");
    return  AnimatedRotation(turns: isCheckmate ? 0.25 : 0, duration: Durations.medium1, child: image);
  }
}


class Queen extends Piece {
  Queen(super.color);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return color == PieceColor.white ? Image.asset("assets/white-queen.png") : Image.asset("assets/black-queen.png");
  }
}

class Pawn extends Piece {
  Pawn(super.color);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return color == PieceColor.white ? Image.asset("assets/white-pawn.png") : Image.asset("assets/black-pawn.png");
  }
}

class Rook extends Piece {
  Rook(super.color);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return color == PieceColor.white ? Image.asset("assets/white-rook.png") : Image.asset("assets/black-rook.png");
  }
}

class Bishop extends Piece {
  Bishop(super.color);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return color == PieceColor.white ? Image.asset("assets/white-bishop.png") : Image.asset("assets/black-bishop.png");
  }
}

class Knight extends Piece {
  Knight(super.color);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return color == PieceColor.white ? Image.asset("assets/white-knight.png") : Image.asset("assets/black-knight.png");
  }
}

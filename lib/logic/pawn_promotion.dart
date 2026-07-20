import 'dart:math';

import 'package:chess_board/widgets/game_board.dart';
import 'package:chess_board/widgets/piece.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pawn_promotion.g.dart';

@riverpod
class PawnPromotionPrompt extends _$PawnPromotionPrompt {
  @override
  Pawn? build() {
    final board = ref.watch(boardProvider);
    final index = board.pawnPromotingIndex();
    if (index == null) return null;
    return board.pieceByIndex(index) as Pawn;
  }
}

void showCustomDialog(BuildContext context, WidgetRef ref, Pawn pawn) {
  var pieces =[
    Queen(pawn.color),
    Knight(pawn.color),
    Rook(pawn.color),
    Bishop(pawn.color),
  ];

  showGeneralDialog(
    context: context,
    barrierLabel: "Promotion",
    barrierDismissible: false,
    transitionDuration: Duration(milliseconds: 700),
    pageBuilder: (dialogContext, __, ___) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final piece in pieces)
              GestureDetector(
                onTap: () {
                  ref.read(boardProvider.notifier).promotePawn(piece..moves = pawn.moves);
                  Navigator.of(dialogContext).pop();
                },
                child: SizedBox(width: 64, height: 64, child: piece),
              ),
          ],
        ),
      );
    },
    transitionBuilder: (_, anim, __, child) {
      Tween<Offset> tween;
      if (anim.status == AnimationStatus.reverse) {
        tween = Tween(begin: Offset(-1, 0), end: Offset.zero);
      } else {
        tween = Tween(begin: Offset(1, 0), end: Offset.zero);
      }
  
      return SlideTransition(
        position: tween.animate(anim),
        child: FadeTransition(
          opacity: anim,
          child: child,
        ),
      );
    },
  );
}

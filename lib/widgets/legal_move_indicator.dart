import 'package:chess_board/widgets/piece.dart';
import 'package:flutter/material.dart';

class LegalMoveIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      heightFactor: 0.4,
      widthFactor: 0.4,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Color.fromARGB(69, 117, 117, 117),
        ),
      ),
    );
  }
}

class CaptureIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      heightFactor: 0.92,
      widthFactor: 0.92,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color.fromARGB(69, 117, 117, 117),
            width: 5,
          ),
        ),
      ),
    );
  }
}

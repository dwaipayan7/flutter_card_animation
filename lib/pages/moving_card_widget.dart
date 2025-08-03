import 'dart:math';

import 'package:flutter/material.dart';

class MovingCardWidget extends StatefulWidget {
  final String urlFront;
  final String urlBack;

  const MovingCardWidget({
    super.key,
    required this.urlFront,
    required this.urlBack,
  });

  @override
  State<MovingCardWidget> createState() => _MovingCardWidgetState();
}

class _MovingCardWidgetState extends State<MovingCardWidget>
    with TickerProviderStateMixin {
  bool isFront = true;
  double verticalDrag = -30;

  @override
  Widget build(BuildContext context) {
    return Transform(
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001)
        ..rotateX(verticalDrag / 180 * pi),
      alignment: Alignment.center,

      child: isFront
          ? Image.asset(widget.urlFront, fit: BoxFit.contain)
          : Image.asset(widget.urlBack),
    );
  }
}

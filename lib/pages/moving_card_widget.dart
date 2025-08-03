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
  late AnimationController controller;
  late Animation<double> animation;

  bool isFront = true;
  double verticalDrag = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragStart: (details) {},
      onVerticalDragUpdate: (details) {
        setState(() {
          verticalDrag += details.delta.dy;
          verticalDrag %= 360;
          setImageSide();
        });
      },

      onVerticalDragEnd: (details) {
        final double end = 360 - verticalDrag >= 180 ? 0 : 360;

        animation = Tween<double>(
          begin: verticalDrag,
          end: end,
        ).animate(controller)
        ..addListener((){
          setState(() {
            verticalDrag = animation.value;
          });
        });
      },

      child: Transform(
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateX(verticalDrag / 180 * pi),
        alignment: Alignment.center,

        child: isFront
            ? Padding(
              padding: const EdgeInsets.all(24.0),
              child: Image.asset(widget.urlFront, fit: BoxFit.contain),
            )
            : Padding(
              padding: const EdgeInsets.all(24.0),
              child: Image.asset(widget.urlBack),
            ),
      ),
    );
  }

  void setImageSide() {
    if(verticalDrag <= 90 || verticalDrag >= 270){
      isFront = true;
    }else{
      isFront = false;
    }
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_card_animation/pages/moving_card_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return MovingCardWidget(
      urlFront: 'assets/3_front.png',
      urlBack: 'assets/3_back.png',
    );
  }
}

import 'dart:math';

import 'package:dxqd/widgets/coin/animated_coin.dart';

import 'package:flutter/material.dart';

class CoinContainer extends StatefulWidget {
  final Random random = Random();
  CoinContainer({super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<CoinContainer> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this, // Required for Ticker
      duration: const Duration(milliseconds: 500), // Set animation duration
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _controller.reset();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      top: 500,
      child: Align(
        alignment: Alignment.center,
        child: Column(
          children: [AnimatedCoin(animationController: _controller)],
        ),
      ),
    );
  }
}

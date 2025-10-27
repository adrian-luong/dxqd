import 'dart:math';

import 'package:dxqd/models/choice.dart';
import 'package:dxqd/states/choice_list_state.dart';
import 'package:dxqd/states/result_choice_state.dart';
import 'package:dxqd/utils/coin_constant.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AnimatedCoin extends ConsumerStatefulWidget {
  final Random random = Random();
  final AnimationController animationController;
  AnimatedCoin({super.key, required this.animationController});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _State();
}

class _State extends ConsumerState<AnimatedCoin> {
  @override
  Widget build(BuildContext context) {
    List<Choice> possibleChoices = ref.watch(choiceListProvider);
    Choice choice = ref.watch(resultChoiceProvider);

    return Expanded(
      child: MaterialButton(
        onPressed: () {
          int min = 0;
          int max = 1;
          int randomized = min + widget.random.nextInt(max - min + 1);

          final settledChoice = possibleChoices[randomized];
          ref
              .read(resultChoiceProvider.notifier)
              .setChoice(newChoice: settledChoice);
          widget.animationController.forward(from: 0.0);
        },
        onLongPress: () {
          ref.read(resultChoiceProvider.notifier).resetChoice();
          widget.animationController.forward(from: 0.0);
        },
        shape: const CircleBorder(),
        child: AnimatedBuilder(
          animation: widget.animationController,
          builder: (context, child) {
            final scale = 1.0 + (widget.animationController.value * 0.2);
            return Transform.scale(
              scale: scale,
              child: Container(
                width: 100,
                decoration: BoxDecoration(
                  color: !widget.animationController.isAnimating
                      ? choice.color
                      : flippingCoin.color,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 8),
                ),

                child: Center(
                  child: Text(
                    widget.animationController.isAnimating
                        ? flippingCoin.value
                        : choice.value,
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

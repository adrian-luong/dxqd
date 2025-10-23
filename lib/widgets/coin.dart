import 'dart:math';

import 'package:dxqd/models/choice.dart';
import 'package:dxqd/states/choice_list_state.dart';
import 'package:dxqd/states/result_choice_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Coin extends ConsumerWidget {
  final Random random = Random();
  Coin({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Choice> possibleChoices = ref.watch(choiceListProvider);
    Choice choice = ref.watch(resultChoiceProvider);

    return Positioned.fill(
      top: 500,
      child: Align(
        alignment: Alignment.center,
        child: MaterialButton(
          onPressed: () {
            int min = 0;
            int max = 1;
            int randomized = min + random.nextInt(max - min + 1);

            final settledChoice = possibleChoices[randomized];
            ref
                .read(resultChoiceProvider.notifier)
                .setChoice(newChoice: settledChoice);
          },
          onLongPress: () =>
              ref.read(resultChoiceProvider.notifier).resetChoice(),
          shape: const CircleBorder(),
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: choice.color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 8),
            ),
            child: Center(
              child: Text(choice.value, style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ),
    );
  }
}

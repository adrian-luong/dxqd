import 'package:dxqd/models/choice.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChoiceListNotifier extends Notifier<List<Choice>> {
  @override
  List<Choice> build() => [
    Choice(value: 'Hello', indicator: Colors.red),
    Choice(value: 'World', indicator: Colors.green),
  ];

  void updateChoice({required int index, required Choice newChoice}) {
    state[index] = newChoice;
  }
}

final choiceListProvider = NotifierProvider<ChoiceListNotifier, List<Choice>>(
  ChoiceListNotifier.new,
);

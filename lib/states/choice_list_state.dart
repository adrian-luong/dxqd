import 'package:dxqd/models/choice.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChoiceListNotifier extends Notifier<List<Choice>> {
  @override
  List<Choice> build() => [
    Choice(value: 'Hello', color: Colors.red),
    Choice(value: 'World', color: Colors.green),
  ];

  void changeValue({required int index, required String newValue}) =>
      state[index].value = newValue;
  void changeColor({required int index, required Color newColor}) =>
      state[index].color = newColor;
}

final choiceListProvider = NotifierProvider<ChoiceListNotifier, List<Choice>>(
  ChoiceListNotifier.new,
);

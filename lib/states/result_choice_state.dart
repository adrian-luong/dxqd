import 'package:dxqd/models/choice.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class ResultChoiceNotifier extends Notifier<Choice> {
  static final defaultChoice = Choice(
    value: 'Click to flip',
    color: Colors.blue,
  );

  @override
  Choice build() => defaultChoice;

  void setChoice({required Choice newChoice}) => state = newChoice;
  void resetChoice() => state = defaultChoice;
}

final resultChoiceProvider = NotifierProvider<ResultChoiceNotifier, Choice>(
  ResultChoiceNotifier.new,
);

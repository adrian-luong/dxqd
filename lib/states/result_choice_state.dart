import 'package:dxqd/models/choice.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class ResultChoiceNotifier extends Notifier<Choice> {
  @override
  Choice build() => Choice(value: 'Click to flip', color: Colors.blue);

  void setChoice({required Choice newChoice}) => state = newChoice;
  void resetChoice() =>
      state = Choice(value: 'Click to flip', color: Colors.blue);
}

final resultChoiceProvider = NotifierProvider<ResultChoiceNotifier, Choice>(
  ResultChoiceNotifier.new,
);

import 'package:dxqd/models/choice.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class ResultChoiceNotifier extends Notifier<Choice> {
  @override
  Choice build() => Choice(value: 'Click to flip', indicator: Colors.blue);

  void setChoice({required Choice newChoice}) => state = newChoice;
}

final resultChoiceProvider = NotifierProvider<ResultChoiceNotifier, Choice>(
  ResultChoiceNotifier.new,
);

import 'package:dxqd/models/choice.dart';
import 'package:dxqd/utils/coin_constant.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class ResultChoiceNotifier extends Notifier<Choice> {
  @override
  Choice build() => defaultChoice;

  void setChoice({required Choice newChoice}) => state = newChoice;
  void resetChoice() => state = defaultChoice;
}

final resultChoiceProvider = NotifierProvider<ResultChoiceNotifier, Choice>(
  ResultChoiceNotifier.new,
);

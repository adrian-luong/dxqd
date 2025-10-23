import 'package:dxqd/widgets/coin.dart';
import 'package:dxqd/widgets/panel.dart';
import 'package:dxqd/states/choice_list_state.dart';
import 'package:dxqd/models/choice.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Area extends ConsumerWidget {
  const Area({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Choice> choices = ref.watch(choiceListProvider);
    List<Panel> panels = choices
        .asMap()
        .entries
        .map((entry) => Panel(choiceIndex: entry.key, textColor: Colors.white))
        .toList();
    return SizedBox.expand(
      child: Stack(
        children: [
          Row(children: panels),
          Coin(),
        ],
      ),
    );
  }
}

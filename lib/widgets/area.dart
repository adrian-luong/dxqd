import 'package:dxqd/widgets/coin/coin_container.dart';
import 'package:dxqd/widgets/panel/panel_container.dart';
import 'package:dxqd/states/choice_list_state.dart';
import 'package:dxqd/models/choice.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Area extends ConsumerWidget {
  const Area({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Choice> choices = ref.watch(choiceListProvider);
    List<PanelContainer> panels = choices
        .asMap()
        .entries
        .map(
          (entry) =>
              PanelContainer(choiceIndex: entry.key, textColor: Colors.white),
        )
        .toList();

    return SizedBox.expand(
      child: Stack(
        children: [
          Row(children: panels),
          CoinContainer(),
        ],
      ),
    );
  }
}

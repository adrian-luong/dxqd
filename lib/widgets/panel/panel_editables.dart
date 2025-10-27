import 'package:dxqd/models/choice.dart';
import 'package:dxqd/states/choice_list_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PanelEditables extends ConsumerWidget {
  final int choiceIndex;

  const PanelEditables({super.key, required this.choiceIndex});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Choice panelChoice = ref.watch(
      choiceListProvider.select((choices) => choices[choiceIndex]),
    );

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 500,
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              initialValue: panelChoice.value,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'New choice value',
              ),
              onChanged: (value) => ref
                  .read(choiceListProvider.notifier)
                  .changeValue(index: choiceIndex, newValue: value),
            ),
          ),
        ),
        Container(
          width: 500,
          color: Colors.white,
          child: HueRingPicker(
            pickerColor: panelChoice.color,
            onColorChanged: (color) => ref
                .read(choiceListProvider.notifier)
                .changeColor(index: choiceIndex, newColor: color),
          ),
        ),
      ],
    );
  }
}

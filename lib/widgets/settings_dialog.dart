import 'package:dxqd/models/choice.dart';
import 'package:dxqd/states/choice_list_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsDialog extends ConsumerWidget {
  const SettingsDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Choice> choices = ref.watch(choiceListProvider);
    List<Widget> coloredBoxes = choices
        .map(
          (choice) => Container(
            color: choice.color,
            child: Center(
              child: Text(choice.value, style: TextStyle(color: Colors.white)),
            ),
          ),
        )
        .toList();

    return Dialog(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text('Possible choices'),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.count(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                children: [
                  ...coloredBoxes,
                  SizedBox(
                    child: Center(
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.add),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

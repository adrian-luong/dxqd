import 'package:dxqd/states/choice_list_state.dart';
import 'package:dxqd/models/choice.dart';

import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Panel extends ConsumerStatefulWidget {
  final int choiceIndex;
  final Color textColor;

  const Panel({
    super.key,
    required this.choiceIndex,
    this.textColor = Colors.black,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _State();
}

class _State extends ConsumerState<Panel> {
  bool isEditing = false;
  // late final TextEditingController _controller;

  // @override
  // void initState() {
  //   super.initState();
  //   _controller = TextEditingController();
  // }

  // @override
  // void dispose() {
  //   _controller.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    Choice panelChoice = ref.watch(
      choiceListProvider.select((choices) => choices[widget.choiceIndex]),
    );
    // _controller.text = panelChoice.value;

    return Expanded(
      child: Container(
        color: panelChoice.color,
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              isEditing
                  ? Column(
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
                                  .changeValue(
                                    index: widget.choiceIndex,
                                    newValue: value,
                                  ),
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
                                .changeColor(
                                  index: widget.choiceIndex,
                                  newColor: color,
                                ),
                          ),
                        ),
                      ],
                    )
                  : Text(
                      panelChoice.value,
                      style: TextStyle(color: widget.textColor),
                    ),
              IconButton(
                onPressed: () {
                  setState(() => isEditing = !isEditing);
                },
                icon: isEditing ? Icon(Icons.close) : Icon(Icons.edit),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:dxqd/states/choice_list_state.dart';
import 'package:dxqd/models/choice.dart';
import 'package:dxqd/widgets/panel/panel_editables.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PanelContainer extends ConsumerStatefulWidget {
  final int choiceIndex;
  final Color textColor;

  const PanelContainer({
    super.key,
    required this.choiceIndex,
    this.textColor = Colors.black,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _State();
}

class _State extends ConsumerState<PanelContainer> {
  bool isEditing = false;

  @override
  Widget build(BuildContext context) {
    Choice panelChoice = ref.watch(
      choiceListProvider.select((choices) => choices[widget.choiceIndex]),
    );

    return Expanded(
      child: Container(
        color: panelChoice.color,
        child: Center(
          child: isEditing
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    PanelEditables(choiceIndex: widget.choiceIndex),
                    IconButton(
                      onPressed: () => setState(() => isEditing = !isEditing),
                      icon: Icon(Icons.close),
                    ),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      panelChoice.value,
                      style: TextStyle(color: widget.textColor),
                    ),
                    IconButton(
                      onPressed: () => setState(() => isEditing = !isEditing),
                      icon: Icon(Icons.edit),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

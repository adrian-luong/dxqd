import 'package:dxqd/states/choice_list_state.dart';
import 'package:dxqd/models/choice.dart';

import 'package:flutter/material.dart';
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
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Choice panelChoice = ref.watch(
      choiceListProvider.select((choices) => choices[widget.choiceIndex]),
    );
    _controller.text = panelChoice.value;

    return Expanded(
      child: Container(
        color: panelChoice.indicator,
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              isEditing
                  ? Container(
                      width: 250,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          controller: _controller,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'New choice value',
                          ),
                        ),
                      ),
                    )
                  : Text(
                      panelChoice.value,
                      style: TextStyle(color: widget.textColor),
                    ),
              isEditing
                  ? IconButton(
                      onPressed: () {
                        var newChoice = Choice(
                          value: _controller.text,
                          indicator: panelChoice.indicator,
                        );
                        ref
                            .read(choiceListProvider.notifier)
                            .updateChoice(
                              index: widget.choiceIndex,
                              newChoice: newChoice,
                            );
                        setState(() => isEditing = !isEditing);
                      },
                      icon: Icon(Icons.close),
                    )
                  : IconButton(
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

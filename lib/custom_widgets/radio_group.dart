import 'package:flutter/material.dart';

class RadioButtonGroup extends StatefulWidget {
  final String label;
  final String groupValue;
  final List<String> items;
  final Function(String) onSelectedItem;

  const RadioButtonGroup({
    super.key,
    required this.label,
    required this.groupValue,
    required this.items,
    required this.onSelectedItem,
  });

  @override
  State<RadioButtonGroup> createState() => _RadioButtonGroupState();
}

class _RadioButtonGroupState extends State<RadioButtonGroup> {
  late String groupValue;

  @override
  void initState() {
    groupValue = widget.groupValue;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(widget.label, style: Theme.of(context).textTheme.titleSmall),
              for (int i = 0; i < widget.items.length; i++)
                Row(
                  children: [
                    Radio(
                      activeColor: Colors.black87,
                      value: widget.items[i],
                      groupValue: groupValue,
                      onChanged: (value) {
                        setState(() {
                          groupValue = value!;
                        });
                        widget.onSelectedItem(value!);
                      },
                    ),
                    Text(widget.items[i]),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class AddCourseDialog extends StatelessWidget {
  final cont1 = TextEditingController();
  final cont2 = TextEditingController();
  final dynamic action;

  AddCourseDialog({super.key, required this.action});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(),
      actionsAlignment: .spaceEvenly,

      title: const Text('Add Course'),
      content: Column(
        mainAxisSize: .min,
        children: [
          //TODO implement a textformfield with a validator
          TextField(
            controller: cont1,
            decoration: InputDecoration(hint: Text("Name")),
          ),
          TextField(
            controller: cont2,
            decoration: InputDecoration(hint: Text("Section")),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            action(cont1.text, cont2.text);
            Navigator.of(context).pop();
          },
          child: const Text('Add'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}

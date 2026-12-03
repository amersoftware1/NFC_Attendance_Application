import 'package:flutter/material.dart';
import 'package:first_sprint_version_demo/Models/student.dart';

class CustomTable extends StatefulWidget {
  final List<Student> students;
  const CustomTable({super.key, required this.students});

  @override
  State<CustomTable> createState() {
    return _CustomTable();
  }
}

class _CustomTable extends State<CustomTable> {
  @override
  Widget build(BuildContext context) {
    return Table(
      columnWidths: {
        0: FractionColumnWidth(0.2), // 20%
        1: FractionColumnWidth(0.4), // 40%
        2: FractionColumnWidth(0.2), // 20%
      },
      border: TableBorder.all(color: Colors.grey),
      children: [
        TableRow(
          children: [
            Padding(padding: const EdgeInsets.all(10), child: Text("ID")),
            Padding(padding: const EdgeInsets.all(10), child: Text("Name")),
            Padding(padding: const EdgeInsets.all(10), child: Text("UID")),
          ],
        ),

        ...List.generate(widget.students.length, (index) {
          return TableRow(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(widget.students[index].id),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(widget.students[index].name),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(widget.students[index].uid),
              ),
            ],
          );
        }),
      ],
    );
  }
}

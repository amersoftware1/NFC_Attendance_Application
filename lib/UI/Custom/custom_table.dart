import 'package:flutter/material.dart';
import 'package:first_sprint_version_demo/Models/student.dart';

class CustomTable extends StatelessWidget {
  final List<Student> students;
  const CustomTable({super.key, required this.students});

  @override
  Widget build(BuildContext context) {
    return Table(
      border: TableBorder.all(color: Colors.grey),
      children: [
        ...List.generate(StudentsAttributes.values.length, (index) {
          return TableRow(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text("${StudentsAttributes.values.elementAt(index)}"),
              ),
            ],
          );
        }),

        ...List.generate(students.length, (index) {
          return TableRow(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(students[index].id),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(students[index].name),
              ),
            ],
          );
        }),
      ],
    );
  }
}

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
        const TableRow(
          children: [
            Padding(padding: EdgeInsets.all(10), child: Text('ID')),
            Padding(padding: EdgeInsets.all(10), child: Text('Name')),
          ],
        ),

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

import 'package:flutter/material.dart';

class AttendanceStudentCard extends Card {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: .circular(5),
        side: BorderSide(color: const Color.fromARGB(110, 75, 74, 74)),
      ),
      child: ListTile(
        leading: Icon(Icons.account_circle_sharp),
        title: Text("Studet Name"),
        subtitle: Text("Time:xx:xx:xx"),
        trailing: Text("Student Status"),
      ),
    );
  }
}

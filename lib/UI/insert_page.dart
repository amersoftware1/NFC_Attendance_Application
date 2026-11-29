import 'package:flutter/material.dart';
import 'package:first_sprint_version_demo/Logic/insert_student.dart';

class InsertPage extends StatelessWidget {
  InsertPage({super.key});

  final TextEditingController idCont = TextEditingController();
  final TextEditingController nameCont = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            TextField(controller: idCont),
            TextField(controller: nameCont),
            TextButton(
              onPressed: () {
                try {
                  InsertStudent.insertIntoDB(idCont.text, nameCont.text);
                } catch (e) {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("Error"),
                        content: Text(e.toString()),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text("OK"),
                          ),
                        ],
                      );
                    },
                  );
                }
              },
              child: Text("insert Student"),
            ),
          ],
        ),
      ),
    );
  }
}

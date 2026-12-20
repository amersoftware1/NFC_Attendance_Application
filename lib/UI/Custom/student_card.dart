import 'package:flutter/material.dart';

class StudentCard extends StatefulWidget {
  const StudentCard({super.key});

  @override
  State<StatefulWidget> createState() {
    return _StudnetCard();
  }
}

class _StudnetCard extends State<StudentCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.black),
        borderRadius: .circular(5),
      ),
      child: ListTile(
        leading: Icon(Icons.man),
        title: Text("Student Name"),
        subtitle: Text("time: x/y/z"),
        trailing: Card(
          color: Colors.green,
          shape: StadiumBorder(),
          child: SizedBox(
            height: 200,
            width: 100,
            child: Center(
              child: Text(
                "Present",
                style: TextStyle(fontSize: 21, color: Colors.white),
                textAlign: .center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

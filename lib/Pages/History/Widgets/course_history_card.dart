import 'package:flutter/material.dart';

class CourseHistoryCard extends Card {
  final String date;

  const new({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      //TODO fix this monster
      onTap: () {},
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: .circular(20),
          side: BorderSide(color: const Color.fromARGB(125, 36, 35, 35)),
        ),
        //TODO implement date logic
        child: Padding(
          padding: .all(14),
          child: ListTile(
            leading: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                borderRadius: .circular(12),
                color: const Color.fromARGB(255, 233, 232, 229),
              ),
              child: Center(child: Icon(Icons.abc)),
            ),
            title: Text("Date: $date"),
            //TODO implement attendance count logic
            subtitle: Row(
              mainAxisAlignment: .start,
              mainAxisSize: .min,
              children: [
                Text("Present: "),
                SizedBox(width: 8),
                Text("Absent: "),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

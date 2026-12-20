import 'package:flutter/material.dart';

import 'UI/Pages/courses.dart';
import 'UI/Custom/student_card.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: Center(child: StudentCard())),
    ),
  );
}

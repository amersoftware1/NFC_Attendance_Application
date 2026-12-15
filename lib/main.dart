import 'package:flutter/material.dart';

import 'UI/Pages/courses.dart';
import 'AccessLayer/courses_data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: CoursesPage()));
}

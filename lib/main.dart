import 'package:flutter/material.dart';
import 'package:nfc_attendace_app/Models/course_model.dart';
import 'package:nfc_attendace_app/Pages/History/Page/history_page.dart';
import 'package:nfc_attendace_app/Pages/Home/Page/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()));
}

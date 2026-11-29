import 'package:flutter/material.dart';

import 'UI/main_page.dart';

import 'UI/insert_page.dart';
import 'AccessLayer/database_manager.dart';

void main() {
  print("Application Started");
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: MainPage()));
}

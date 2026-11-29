import 'package:flutter/material.dart';

import 'UI/main_page.dart';
import 'AccessLayer/database_helper.dart';
import 'UI/insert_page.dart';
import 'AccessLayer/database_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper.instance.initDb();

  print("Application Started");
  //DatabaseManager.startDB();
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: MainPage()));
}

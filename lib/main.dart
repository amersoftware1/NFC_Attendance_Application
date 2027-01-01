import 'package:flutter/material.dart';
import 'package:nfc_attendace_app/DataBase/_database_manager.dart';
import 'package:nfc_attendace_app/Pages/Home/Page/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  DatabaseManager db = DatabaseManager();
  await db.initDb();

  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()));
}

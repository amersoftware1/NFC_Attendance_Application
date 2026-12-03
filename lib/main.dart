import 'package:flutter/material.dart';

import 'UI/main_page.dart';
import 'AccessLayer/data_access.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DataBase.initDb();

  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: MainPage()));
}

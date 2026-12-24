import 'package:flutter/material.dart';
import 'package:nfc_attendace_app/Pages/Home/Page/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: const HomePage(),
        ),
      ),
    ),
  );
}

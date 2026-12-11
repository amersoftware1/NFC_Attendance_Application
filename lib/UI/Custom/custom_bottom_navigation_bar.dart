import 'package:flutter/material.dart';

import '../Pages/history.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CustomBottomNavigationBar();
  }
}

class _CustomBottomNavigationBar extends State<CustomBottomNavigationBar> {
  late int index;

  @override
  void initState() {
    super.initState();
    index = 0;
  }

  @override
  void setState(VoidCallback fn) {
    super.setState(fn);
    index = 0;
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      onTap: (value) {
        if (value == 1) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => HistoryPage()),
          );
        }
        setState(() {
          index = value;
        });
      },
      currentIndex: index,
      selectedItemColor: Colors.green,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
      ],
    );
  }
}

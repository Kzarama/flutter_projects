import 'package:flutter/material.dart';
import 'package:maps_flutter/pages/home_page.dart';
import 'package:maps_flutter/pages/list_view.dart';
import 'package:maps_flutter/pages/single_child_scroll_view.dart';

class MyBottonNavigation extends StatefulWidget {
  const MyBottonNavigation({super.key});

  @override
  State<MyBottonNavigation> createState() => _MyBottonNavigationState();
}

class _MyBottonNavigationState extends State<MyBottonNavigation> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    MySingleChildScrollView(),
    MyListView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.onetwothree),
            label: "Single child",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "List view"),
        ],
        currentIndex: _selectedIndex,
        onTap: (value) => setState(() {
          _selectedIndex = value;
        }),
      ),
    );
  }
}

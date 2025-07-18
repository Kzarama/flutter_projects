import 'package:flutter/material.dart';
import 'package:maps_flutter/pages/widgets/list_view.dart';
import 'package:maps_flutter/pages/widgets/single_child_scroll_view.dart';

class MyBottomNavigation extends StatefulWidget {
  const MyBottomNavigation({super.key});

  @override
  State<MyBottomNavigation> createState() => _MyBottomNavigationState();
}

class _MyBottomNavigationState extends State<MyBottomNavigation> {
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

import 'package:flutter/material.dart';
import 'package:maps_flutter/layout.dart';

class MyListView extends StatelessWidget {
  const MyListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Layout(
      title: 'List',
      child: SafeArea(
        child: ListView.builder(
          itemCount: 1000,
          itemBuilder: (_, index) {
            print('render');
            return Container(
              height: 100,
              color: Colors.red,
              alignment: Alignment.center,
              margin: const EdgeInsets.all(8),
              child: const FlutterLogo(size: 50),
            );
          },
        ),
      ),
    );
  }
}

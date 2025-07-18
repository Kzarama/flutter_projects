import 'package:flutter/material.dart';
import 'package:maps_flutter/layout.dart';

class KeybordBehavior extends StatelessWidget {
  const KeybordBehavior({super.key});

  @override
  Widget build(BuildContext context) {
    return Layout(
      title: 'Single Child Scroll',
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: TextField(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

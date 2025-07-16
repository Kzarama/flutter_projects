import 'package:flutter/material.dart';
import 'package:maps_flutter/layout.dart';

class MySingleChildScrollView extends StatelessWidget {
  const MySingleChildScrollView({super.key});

  @override
  Widget build(BuildContext context) {
    final listColors = List.generate(
      18,
      (index) => Container(
        color: Colors.primaries[index],
        alignment: Alignment.center,
        width: 100,
        height: 100,
        child: Text('${index + 1}'),
      ),
    );

    return Layout(
      title: 'Single Child Scroll',
      child: SafeArea(
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: listColors),
            ),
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
                    ...listColors,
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

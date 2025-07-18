import 'package:flutter/material.dart';
import 'package:maps_flutter/extensions/screen_extension.dart';
import 'package:maps_flutter/layout.dart';

class ContextInfo extends StatelessWidget {
  const ContextInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = context.screenSize;

    return Layout(
      title: 'Context info',
      child: Center(
        child: Container(
          width: screenSize.width / 2,
          height: screenSize.height / 4,
          color: Colors.red,
          child: Center(
            child: Text(
              'width: ${screenSize.width}\nheight: ${screenSize.height}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
            ),
          ),
        ),
      ),
    );
  }
}

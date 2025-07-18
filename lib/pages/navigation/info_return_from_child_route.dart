import 'package:flutter/material.dart';
import 'package:maps_flutter/layout.dart';

class InfoReturnFromChildRoute extends StatelessWidget {
  const InfoReturnFromChildRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Layout(
      title: 'Color picker',
      child: ListView.builder(
        itemCount: Colors.primaries.length,
        itemBuilder: (_, index) {
          final Color color = Colors.primaries[index];
          return GestureDetector(
            onTap: () => Navigator.pop(context, color),
            child: Container(width: double.infinity, height: 50, color: color),
          );
        },
      ),
    );
  }
}

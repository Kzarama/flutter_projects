import 'package:flutter/material.dart';
import 'package:maps_flutter/layout.dart';

class RouteParams extends StatelessWidget {
  final String textParam;
  const RouteParams({super.key, required this.textParam});

  @override
  Widget build(BuildContext context) {
    return Layout(
      title: 'route params',
      child: Center(
        child: Text(textParam, style: const TextStyle(fontSize: 30)),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Layout extends StatelessWidget {
  final String title;
  final Widget child;
  const Layout({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarBrightness: Brightness.dark,
        ),
        elevation: 10,
        shadowColor: Colors.red,
      ),
      body: SafeArea(child: child),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.home, size: 30),
        onPressed: () =>
            Navigator.popUntil(context, (route) => route.settings.name == '/'),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniStartDocked,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:maps_flutter/routes.dart';

class Layout extends StatefulWidget {
  final String title;
  final Widget child;
  const Layout({super.key, required this.title, required this.child});

  @override
  State<Layout> createState() => LayoutState();
}

class LayoutState extends State<Layout> {
  Color shadowColor = Colors.red;

  void updateColor(Color newColor) => setState(() => (shadowColor = newColor));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarBrightness: Brightness.dark,
        ),
        elevation: 10,
        shadowColor: shadowColor,
      ),
      body: SafeArea(child: widget.child),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        child: const Icon(Icons.home, size: 30, color: Colors.red),
        onPressed: () {
          if (ModalRoute.of(context)!.settings.name != Routes.home) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              Routes.initialRoute,
              (_) => false,
            );
          }
        },
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniStartDocked,
    );
  }
}

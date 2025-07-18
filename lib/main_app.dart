import 'package:flutter/material.dart';
import 'routes.dart';

class MainApp extends StatelessWidget {
  final bool isDarkMode;
  const MainApp({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
      initialRoute: Routes.initialRoute,
      routes: appRoutes,
      debugShowCheckedModeBanner: false,
    );
  }
}

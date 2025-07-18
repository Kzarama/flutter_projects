import 'package:flutter/material.dart';
import 'package:maps_flutter/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  bool darkMode = prefs.getBool('darkMode') ?? false;
  runApp(MainApp(isDarkMode: darkMode));
}

class MainApp extends StatelessWidget {
  final bool isDarkMode;
  const MainApp({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final focus = FocusScope.of(context);
        final focused = focus.focusedChild;
        if (focused != null && !focused.hasPrimaryFocus) {
          focused.unfocus();
        }
      },
      child: MaterialApp(
        theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
        initialRoute: Routes.initialRoute,
        routes: appRoutes,
      ),
    );
  }
}

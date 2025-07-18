import 'package:flutter/material.dart';
import 'package:maps_flutter/main_app.dart';
import 'package:maps_flutter/consts/store.dart';
import 'package:maps_flutter/services/store_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _loadThemeAndStartApp();
  }

  Future<void> _loadThemeAndStartApp() async {
    final isDarkMode = await StoreService.getStore(Store.darkMode, false);

    await Future.delayed(const Duration(seconds: 1));

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => MainApp(isDarkMode: isDarkMode)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: FlutterLogo(size: 100)));
  }
}

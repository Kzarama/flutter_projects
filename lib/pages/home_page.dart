import 'package:flutter/material.dart';
import 'package:maps_flutter/layout.dart';
import 'package:maps_flutter/routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    navigateToRoute(String route, String title) => TextButton(
      onPressed: () => Navigator.pushNamed(context, route),
      child: Text(title),
    );

    return Layout(
      title: 'Home',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          navigateToRoute(Routes.map, 'Mapa'),
          navigateToRoute(Routes.store, 'Store'),
          navigateToRoute(Routes.drawer, 'Drawer'),
          navigateToRoute(Routes.singleChildScroll, 'Single child scroll view'),
          navigateToRoute(Routes.listView, 'List view'),
          navigateToRoute(Routes.bottomNavigation, 'Bottom navigation'),
        ],
      ),
    );
  }
}

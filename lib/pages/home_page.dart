import 'package:flutter/material.dart';
import 'package:maps_flutter/layout.dart';
import 'package:maps_flutter/routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Color selectedColor = Colors.red;

  final GlobalKey<LayoutState> layoutKey = GlobalKey<LayoutState>();

  @override
  Widget build(BuildContext context) {
    navigateToRoute(String route, String title, [String? arguments]) =>
        ListTile(
          onTap: () =>
              // Retornar datos desde una ruta
              Navigator.pushNamed(context, route, arguments: arguments).then(
                (value) => layoutKey.currentState?.updateColor(
                  (value ?? Colors.red) as Color,
                ),
              ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          trailing: const Icon(Icons.arrow_right, color: Colors.red),
        );

    return Layout(
      title: 'Home',
      key: layoutKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            navigateToRoute(Routes.map, 'Mapa'),
            navigateToRoute(Routes.store, 'Persistent storage'),
            navigateToRoute(Routes.drawer, 'Drawer'),
            navigateToRoute(
              Routes.routeParams,
              'Route params',
              'Route params ex',
            ),
            navigateToRoute(Routes.contextInfo, 'Context info'),
            navigateToRoute(Routes.keyboardBehavior, 'Keyboard behavior'),
            navigateToRoute(
              Routes.singleChildScroll,
              'Single child scroll view',
            ),
            navigateToRoute(Routes.listView, 'List view'),
            navigateToRoute(Routes.bottomNavigation, 'Bottom navigation'),
            navigateToRoute(
              Routes.infoReturnFromChildRoute,
              'Info return from child',
            ),
            navigateToRoute(Routes.popScopeBackRoute, 'Pop scope'),
            navigateToRoute(Routes.dialogs, 'Dialogs'),
            navigateToRoute(Routes.inputs, 'Inputs'),
            navigateToRoute(Routes.counterProvider, 'Counter provider'),
          ],
        ),
      ),
    );
  }
}

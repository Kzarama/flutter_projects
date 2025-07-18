import 'package:flutter/widgets.dart';
import 'package:maps_flutter/pages/botton_navigation.dart';
import 'package:maps_flutter/pages/color_picker.dart';
import 'package:maps_flutter/pages/dialogs.dart';
import 'package:maps_flutter/pages/drawer.dart';
import 'package:maps_flutter/pages/home_page.dart';
import 'package:maps_flutter/pages/inputs_page.dart';
import 'package:maps_flutter/pages/list_view.dart';
import 'package:maps_flutter/pages/map_page.dart';
import 'package:maps_flutter/pages/single_child_scroll_view.dart';
import 'package:maps_flutter/pages/splash.dart';
import 'package:maps_flutter/pages/store_page.dart';

Map<String, WidgetBuilder> get appRoutes => {
  Routes.splash: (_) => const MySplash(),
  Routes.home: (_) => const HomePage(),
  Routes.map: (_) => const MapComponent(),
  Routes.store: (_) => const StoreComponent(),
  Routes.drawer: (context) {
    final text = ModalRoute.of(context)!.settings.arguments as String;
    return MyDrawer(textParam: text);
  },
  Routes.singleChildScroll: (_) => const MySingleChildScrollView(),
  Routes.listView: (_) => const MyListView(),
  Routes.bottomNavigation: (_) => const MyBottonNavigation(),
  Routes.colorPicker: (_) => const ColorPicker(),
  Routes.dialogs: (_) => const Dialogs(),
  Routes.inputs: (_) => const InputsPage(),
};

class Routes {
  Routes._();

  static const initialRoute = splash;
  static const splash = '/splash';
  static const home = '/home';
  static const map = '/map';
  static const store = '/store';
  static const drawer = '/drawer';
  static const singleChildScroll = '/singleChildScroll';
  static const listView = '/listView';
  static const bottomNavigation = '/bottomNavigation';
  static const colorPicker = '/colorPicker';
  static const dialogs = '/dialogs';
  static const inputs = '/inputs';
}

import 'package:flutter/widgets.dart';
import 'package:maps_flutter/pages/botton_navigation.dart';
import 'package:maps_flutter/pages/drawer.dart';
import 'package:maps_flutter/pages/home_page.dart';
import 'package:maps_flutter/pages/list_view.dart';
import 'package:maps_flutter/pages/map_page.dart';
import 'package:maps_flutter/pages/single_child_scroll_view.dart';
import 'package:maps_flutter/pages/store_page.dart';

Map<String, WidgetBuilder> get appRoutes => {
  '/': (_) => const HomePage(),
  Routes.map: (_) => const MapComponent(),
  Routes.store: (_) => const StoreComponent(),
  Routes.drawer: (_) => const MyDrawer(),
  Routes.singleChildScroll: (_) => const MySingleChildScrollView(),
  Routes.listView: (_) => const MyListView(),
  Routes.bottomNavigation: (_) => const MyBottonNavigation(),
};

class Routes {
  Routes._();

  static const map = '/map';
  static const store = '/store';
  static const drawer = '/drawer';
  static const singleChildScroll = '/singleChildScroll';
  static const listView = '/listView';
  static const bottomNavigation = '/bottomNavigation';
}

import 'package:flutter/widgets.dart';
import 'package:maps_flutter/pages/counter_provider_inherited_widget.dart';
import 'package:maps_flutter/pages/home_page.dart';
import 'package:maps_flutter/pages/keybord_behavior.dart';
import 'package:maps_flutter/pages/map_page.dart';
import 'package:maps_flutter/pages/navigation/bottom_navigation.dart';
import 'package:maps_flutter/pages/navigation/context_info.dart';
import 'package:maps_flutter/pages/navigation/info_return_from_child_route.dart';
import 'package:maps_flutter/pages/navigation/pop_scope_back_route.dart';
import 'package:maps_flutter/pages/navigation/route_params.dart';
import 'package:maps_flutter/pages/persistent_storage.dart';
import 'package:maps_flutter/pages/widgets/dialogs.dart';
import 'package:maps_flutter/pages/widgets/drawer.dart';
import 'package:maps_flutter/pages/widgets/inputs_page.dart';
import 'package:maps_flutter/pages/widgets/list_view.dart';
import 'package:maps_flutter/pages/widgets/single_child_scroll_view.dart';

Map<String, WidgetBuilder> get appRoutes => {
  Routes.home: (_) => const HomePage(),
  Routes.map: (_) => const MapComponent(),
  Routes.store: (_) => const PersistentStorage(),
  Routes.drawer: (_) => const MyDrawer(),
  Routes.routeParams: (context) {
    Object? text = ModalRoute.of(context)?.settings.arguments;
    if (text == null || text is! String) text = '';
    return RouteParams(textParam: text);
  },
  Routes.contextInfo: (_) => const ContextInfo(),
  Routes.keyboardBehavior: (_) => const KeybordBehavior(),
  Routes.singleChildScroll: (_) => const MySingleChildScrollView(),
  Routes.listView: (_) => const MyListView(),
  Routes.bottomNavigation: (_) => const MyBottomNavigation(),
  Routes.infoReturnFromChildRoute: (_) => const InfoReturnFromChildRoute(),
  Routes.popScopeBackRoute: (_) => const PopScopeBackRoute(),
  Routes.dialogs: (_) => const Dialogs(),
  Routes.inputs: (_) => const InputsPage(),
  Routes.counterProvider: (_) => const Counter(),
};

class Routes {
  Routes._();

  static const initialRoute = home;
  static const home = '/home';

  static const map = '/map';
  static const store = '/persistent-storage';
  static const drawer = '/drawer';
  static const routeParams = '/route-params';
  static const contextInfo = '/context-info';
  static const keyboardBehavior = '/keyboard-behavior';
  static const singleChildScroll = '/single-child-scroll';
  static const listView = '/listView';
  static const bottomNavigation = '/bottom-navigation';
  static const infoReturnFromChildRoute = '/info-return-from-child-route';
  static const popScopeBackRoute = '/pop-scope-back-route';
  static const dialogs = '/dialogs';
  static const inputs = '/inputs';
  static const counterProvider = '/counter-provider';
}

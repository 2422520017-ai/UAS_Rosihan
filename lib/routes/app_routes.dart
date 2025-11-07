import 'package:flutter/material.dart';
import '../presentation/child_health_dashboard_screen/child_health_dashboard_screen.dart';
import '../presentation/child_data_input_screen/child_data_input_screen.dart';

import '../presentation/app_navigation_screen/app_navigation_screen.dart';

class AppRoutes {
  static const String childHealthDashboardScreen =
      '/child_health_dashboard_screen';
  static const String childDataInputScreen = '/child_data_input_screen';

  static const String appNavigationScreen = '/app_navigation_screen';
  static const String initialRoute = '/';

  static Map<String, WidgetBuilder> get routes => {
        childHealthDashboardScreen: (context) => ChildHealthDashboardScreen(),
        childDataInputScreen: (context) => ChildDataInputScreen(),
        appNavigationScreen: (context) => AppNavigationScreen(),
        initialRoute: (context) => AppNavigationScreen()
      };
}

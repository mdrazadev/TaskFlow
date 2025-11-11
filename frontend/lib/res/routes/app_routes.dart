import 'package:flutter/material.dart';
import 'package:frontend/res/routes/routes_name.dart' show RoutesName;
import 'package:frontend/screens/home/home_screen.dart' show HomeScreen;
import 'package:frontend/screens/login/login_screen.dart' show LoginScreen;
import 'package:frontend/screens/splash/splash_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    RoutesName.splash: (context) => const SplashScreen(),
    RoutesName.home: (context) => const HomeScreen(),
    RoutesName.login: (context) => const LoginScreen(),
  };
}

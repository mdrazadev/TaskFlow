import 'package:flutter/material.dart';
import 'package:frontend/res/routes/routes_name.dart';

class SplashProvider with ChangeNotifier {
  void isLoggedIn(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushNamedAndRemoveUntil(
        // ignore: use_build_context_synchronously
        context,
        RoutesName.login,
        (route) => false,
      );
    });
  }
}

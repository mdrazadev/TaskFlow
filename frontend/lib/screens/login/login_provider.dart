// ignore_for_file: prefer_final_fields

import 'package:flutter/material.dart';

class LoginProvider with ChangeNotifier {
  bool _isPasswordHidden = true;

  bool get isPasswordHidden => _isPasswordHidden;

  void togglePassVisibility() {
    _isPasswordHidden = !isPasswordHidden;
    notifyListeners();
  }
}

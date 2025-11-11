// ignore_for_file: prefer_final_fields

import 'package:flutter/material.dart';

class HomeProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
}

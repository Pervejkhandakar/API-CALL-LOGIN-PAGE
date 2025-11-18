import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  /// Simulate API login
  Future<bool> login(String username, String password) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // simulate API delay

    _isLoading = false;

    if (username == 'admin@gmail.com' && password == 'admin1234') {
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }

    notifyListeners();
    return false;
  }
}

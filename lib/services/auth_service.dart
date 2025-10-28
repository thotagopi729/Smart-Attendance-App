import 'package:flutter/material.dart';

class AuthService extends ChangeNotifier {
  bool isLoggedIn = false; // default user logged out
  bool isLoading = true; // loading state

  Future<void> loadUser() async {
    // Simulate loading user from storage or API
    await Future.delayed(const Duration(seconds: 1));

    // After loading:
    isLoggedIn = false; // change to true if token exists
    isLoading = false;
    notifyListeners();
  }

  Future<void> login() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    isLoggedIn = true;
    isLoading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    isLoggedIn = false;
    notifyListeners();
  }
}

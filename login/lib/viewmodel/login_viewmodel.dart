import 'package:flutter/material.dart';

class LoginViewModel extends ChangeNotifier {
  String _username = '';
  final ValueNotifier<bool> _isLoading = ValueNotifier(false);

  String get username => _username;
  bool get isLoading => _isLoading.value;

  ValueNotifier<bool> get isLoadingNotifier => _isLoading;

  void setUsername(String value) {
    _username = value;
    notifyListeners();
  }

  bool get canLogin => _username.isNotEmpty && !_isLoading.value;

  Future<void> login() async {
    _isLoading.value = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    _isLoading.value = false;
    notifyListeners();
  }
}
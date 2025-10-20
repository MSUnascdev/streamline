import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/com/services/network/auth_service.dart';

class LoginViewModel extends ChangeNotifier {
  String email = '';
  String password = '';
  bool loading = false;
  String? error;

  final AuthService _authService = AuthService();

  void setEmail(String value) {
    if (email == value) return;
    email = value;
    error = null;
    notifyListeners();
  }

  void setPassword(String value) {
    if (password == value) return;
    password = value;
    error = null;
    notifyListeners();
  }

  Future<bool> login() async {
    loading = true;
    error = null;
    notifyListeners();

    try {
      final user = await _authService.login(email, password);

      return true;
    } catch (e) {
      error = 'Login failed: ${e.toString()}';
      return false;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  void clear() {
    email = '';
    password = '';
    error = null;
    loading = false;
    notifyListeners();
  }
}
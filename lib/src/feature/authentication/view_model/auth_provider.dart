import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:journal_system/core/utils/toast_service.dart';

import '../view/login_screen.dart';

enum AuthStatus { idle, loading, authenticated, error }

class AuthProvider extends ChangeNotifier {
   final GlobalKey<FormBuilderState> loginFormKey =
      GlobalKey<FormBuilderState>();
  AuthStatus _status = AuthStatus.idle;
  String? _token;
  String? _role;
  String? _errorMessage;

  AuthStatus get status => _status;
  String? get token => _token;
  String? get role => _role;
  String? get errorMessage => _errorMessage;

  Future<void> login({required String email, required String password, required BuildContext context}) async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 2));

      if (email == 'admin@test.com' && password == '123456') {
        _token = 'mock_admin_token';
        _role = 'admin';
      } else if (email == 'user@test.com' && password == '123456') {
        _token = 'mock_user_token';
        _role = 'user';
      } else {
        ToastMessage.error(context, message: "Invalid email or password");
        throw Exception('Invalid email or password');
      }

      _status = AuthStatus.authenticated;
    } catch (e) {
      _status = AuthStatus.error;
      _errorMessage = e.toString().replaceAll('Exception:', '').trim();
    }

    notifyListeners();
  }

  bool _obscurePassword = true;
  bool get obscurePassword => _obscurePassword;

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  void logout(BuildContext context) {
    _token = null;
    _role = null;
    _status = AuthStatus.idle;
    Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    notifyListeners();
  }
}

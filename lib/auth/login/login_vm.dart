// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';
// import '../../services/api_client.dart';

class LoginVM extends BaseViewModel {
  final formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';
  bool rememberMe = false;

  onChange(bool? v) {
    rememberMe = v!;
    notifyListeners();
  }

  String? onEmailValidator(String? v) {
    if (v == null || v.isEmpty) {
      return 'Email is required';
    }
    return null;
  }

  onEmailSaved(String? v) {
    email = v!;
  }

  String? onPasswordValidator(String? v) {
    if (v == null || v.isEmpty) {
      return 'Password is required';
    }
    if (v.length < 8 ||
        !RegExp(r'[A-Z]').hasMatch(v) ||
        !RegExp(r'[a-z]').hasMatch(v) ||
        !RegExp(r'\d').hasMatch(v) ||
        !RegExp(r'[!@#$%^&amp;*(),.?":{}|&lt;&gt;]').hasMatch(v)) {
      return "Password must be at least 8 characters long, contain at least one uppercase letter, one lowercase letter, one digit, and one special character.";
    }
    return null;
  }

  onPasswordSaved(String? v) {
    password = v!;
  }

  onLogin(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();
      setBusy(true);
      final resp = await ApiClient.login(
          endpoint: 'auth/login',
          request: {'email': email, 'password': password});

      if (resp.status == 'Ok') {
        // window.localStorage['auth_token'] = resp.data['authToken'];
        // CHIRouter.popUntilHomeRoute(context, const HomeVU());
        Router.neglect(context, () {
          context.go('/home');
        });
        // context.go('/home');
        debugPrint('$email signed in');
      } else {
        setBusy(false);
        Utils.showErrorSnack(context, resp.message!);
      }
    }
  }
}

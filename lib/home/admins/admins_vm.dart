import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

import 'admins.dart';

class AdminsVM extends TableViewModel {
  final formKey = GlobalKey<FormState>();
  int? selectedIndex;
  BuildContext context;
  List<Admin> admins = [];
  List<Admin> duplicateAdmins = [];
  String name = '';
  String phone = '';
  String email = '';
  String password = '';
  String confirmPassword = '';
  AdminsVM(this.context);
  @override
  Future<void> fetchData() async {
    if (refresh) page = 1;
    if (loading) setBusy(true);
    print(' ========== ${ApiClient.instance.authToken}');
    final resp = await ApiClient.get<AdminList>(
        endpoint: 'user/admins',
        request: {
          'page': page,
          'per_page': perPage,
          'search': search,
        },
        fromJson: AdminList.fromJson);
    if (resp.status == 'Ok') {
      if (refresh) {
        admins.clear();
        duplicateAdmins.clear();
        refresh = false;
      }
      totalRecords = resp.data?.totalRecords ?? 0;
      admins = resp.data?.records ?? [];
      if ((duplicateAdmins.length / perPage).ceil() < page) {
        duplicateAdmins.addAll(admins);
      } else {
        duplicateAdmins.removeWhere((element) {
          final idx = duplicateAdmins.indexOf(element);
          return idx >= page * perPage;
        });
      }
    } else {
      CHIDialogs.showErrorAlert(
        context,
        title: 'Error',
        message: resp.message!,
        onConfirm: () => Navigator.pop(context),
      );
    }
    setBusy(false);
  }

  onSaveName(String? v) => name = v!;

  onSavePhone(String? v) => phone = v!;

  onSaveEmail(String? v) => email = v!;

  onSavePassword(String? v) => password = v!;

  String? onValidateName(String? v) {
    if (!(v.existAndNotEmpty)) {
      return 'Field is mandatory';
    }
    return null;
  }

  String? onValidatePhone(String? v) {
    if (!(v.existAndNotEmpty)) {
      return 'Field is mandatory';
    }
    return null;
  }

  String? onValidateEmail(String? v) {
    final RegExp emailRegExp =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

    if (!(v.existAndNotEmpty)) {
      return 'Field is mandatory';
    } else if (!emailRegExp.hasMatch(v!)) {
      return 'Invalid email address.';
    }
    return null;
  }

  String? onValidatePassword(String? v) {
    const int minLength = 8;
    final RegExp hasUppercase = RegExp(r'[A-Z]');
    final RegExp hasLowercase = RegExp(r'[a-z]');
    final RegExp hasDigit = RegExp(r'\d');
    final RegExp hasSpecialChar = RegExp(r'[!@#\$&*~]');

    if (v == null || v.length < minLength) {
      return 'Password must be at least $minLength characters long.';
    }
    if (!hasUppercase.hasMatch(v)) {
      return 'Password must contain at least one uppercase letter.';
    }
    if (!hasLowercase.hasMatch(v)) {
      return 'Password must contain at least one lowercase letter.';
    }
    if (!hasDigit.hasMatch(v)) {
      return 'Password must contain at least one digit.';
    }
    if (!hasSpecialChar.hasMatch(v)) {
      return 'Password must contain at least one special character: !@#\$&*~';
    }
    return null;
  }

  String? onValidateConfirmPassword(String? cPassword) {
    if (password != cPassword) {
      return 'Passwords are not matching';
    }
    return null;
  }

  onCreateAdmin(String? id, {bool changePassword = false}) async {
    if (formKey.currentState!.validate()) {
      setBusy(true);
      formKey.currentState!.save();
      final req = changePassword
          ? {
              'password': password,
            }
          : {
              'email': email,
              if (id == null) 'password': password,
              if (id == null) 'phone_number': phone,
              'name': name
            };
      final resp = id == null && !changePassword
          ? await ApiClient.post(endpoint: 'auth/signup/admin', request: req)
          : await ApiClient.patch(endpoint: 'user/$id', request: req);
      if (resp.status == 'Ok') {
        Navigator.pop(context);
        fetchData();
      } else {
        CHIDialogs.showErrorAlert(
          context,
          title: 'Error',
          message: resp.message!,
          onConfirm: () => Navigator.pop(context),
        );
      }
      setBusy(false);
      debugPrint(
          'Name: $name\nPhone: $phone\nEmail: $email\nPassword: $password');
    }
  }
}

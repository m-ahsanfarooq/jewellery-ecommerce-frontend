import 'package:ecommerce_frontend/auth/login/login_vm.dart';
import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:stacked/stacked.dart';

import 'login_mobile_vu.dart';
import 'login_web_vu.dart';

class LoginVU extends StackedView<LoginVM> {
  const LoginVU({super.key});

  @override
  Widget builder(BuildContext context, LoginVM viewModel, Widget? child) {
    return Scaffold(
      body: Form(
        key: viewModel.formKey,
        child: CHIResponsiveView(
            mobile: LoginMobileVU(viewModel: viewModel),
            webSmall: LoginMobileVU(viewModel: viewModel),
            medium: LoginWebVU(viewModel: viewModel),
            large: LoginWebVU(viewModel: viewModel)),
      ),
    );
  }

  @override
  LoginVM viewModelBuilder(BuildContext context) {
    return LoginVM();
  }
}

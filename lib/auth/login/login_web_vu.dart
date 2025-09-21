import 'package:ecommerce_frontend/auth/login/login_vm.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

class LoginWebVU extends StatelessWidget {
  const LoginWebVU({super.key, required this.viewModel});

  final LoginVM viewModel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: authView(context),
        ),
        Expanded(
          child: authDescription(context),
        )
      ],
    );
  }

  Padding authView(BuildContext context) {
    return Padding(
      padding: 60.padX,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Welcome back',
            style: CHIStyles.xlBoldStyle,
          ),
          Text(
            'Please enter your details',
            style: CHIStyles.mdNormalStyle,
          ),
          16.spaceY,
          CHIEmailField(
            heading: 'Email',
            initialValue: 'superAdmin@gmail.com',
            fillColor: const Color.fromRGBO(55, 65, 81, 1),
            validator: viewModel.onEmailValidator,
            onSaved: viewModel.onEmailSaved,
          ),
          16.spaceY,
          CHIPasswordField(
            initialValue: 'SuperAdmin@1',
            fillColor: const Color.fromRGBO(55, 65, 81, 1),
            heading: 'Password',
            validator: viewModel.onPasswordValidator,
            onSaved: viewModel.onPasswordSaved,
          ),
          16.spaceY,
          // Row(
          //   children: [
          // CHICheckBox(
          //   value: viewModel.rememberMe,
          //   onChanged: viewModel.onChange,
          // ),
          // 8.spaceX,
          // Text(
          //   'Remember me',
          //   style: CHIStyles.smMediumStyle,
          // ),
          // const Spacer(),
          // TextButton(
          //     onPressed: () {},
          //     child: Text('Forgot password?'.toCapitalized()))
          //   ],
          // ),
          16.spaceY,
          CHIButton(
            label: 'Sign in',
            onTap: () {
              viewModel.onLogin(context);
            },
          ),
          28.spaceY,
          TextButton(
              onPressed: () {
                context.go('/privacy');
              },
              child: Text('Privacy Policy'))
        ],
      ),
    );
  }

  Widget authDescription(BuildContext context) {
    return Container(
      color: context.appTheme.primaryColor,
      child: Padding(
        padding: 20.padX,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Image.asset('assets/logo1.png',height: 50,width: 50,),
                8.spaceX,
                Text(
                  'Lotusbyhina',
                  textAlign: TextAlign.end,
                  style: CHIStyles.displayXsSemiBoldStyle,
                )
              ],
            ),
            Text(
              'Shop top brands online and in-store',
              style: CHIStyles.displayXsBoldStyle.copyWith(fontSize: 36),
            ),
            4.spaceY,
            Text(
              'Embark on an exclusive shopping journey where premier brands converge both online and in-store. From cutting-edge electronics to fashion-forward apparel, our curated selection ensures you access the pinnacle of quality and innovation. Elevate your style and tech game with us!',
              style: CHIStyles.mdNormalStyle,
            )
          ],
        ),
      ),
    );
  }
}

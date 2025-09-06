import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';
import '../privacy_policy/privacy_policy.dart';
import 'login_vm.dart';

class LoginMobileVU extends StatelessWidget {
  const LoginMobileVU({super.key, required this.viewModel});
  final LoginVM viewModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: 20.padX,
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
            fillColor: const Color.fromRGBO(55, 65, 81, 1),
            validator: viewModel.onEmailValidator,
            onSaved: viewModel.onEmailSaved,
          ),
          16.spaceY,
          CHIPasswordField(
            fillColor: const Color.fromRGBO(55, 65, 81, 1),
            heading: 'Password',
            validator: viewModel.onPasswordValidator,
            onSaved: viewModel.onPasswordSaved,
          ),
          16.spaceY,
          // Row(
          //   children: [
          //     CHICheckBox(
          //       value: viewModel.rememberMe,
          //       onChanged: viewModel.onChange,
          //     ),
          //     8.spaceX,
          //     Text(
          //       'Remember me',
          //       style: CHIStyles.smMediumStyle,
          //     ),
          //     const Spacer(),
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
          16.spaceY,
          TextButton(
              onPressed: () {
                CHIRouter.push(context, PrivacyPolicyVU());
              },
              child: Text('Privacy Policy'))
        ],
      ),
    );

    // Row(
    //   children: [
    //     const Expanded(
    //       child: Column(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children: [Text('Welcome back')],
    //       ),
    //     ),
    //     Expanded(
    //       child: Container(
    //         color: context.appTheme.primaryColor,
    //         child: Padding(
    //           padding: 20.padX,
    //           child: Column(
    //             crossAxisAlignment: CrossAxisAlignment.start,
    //             mainAxisAlignment: MainAxisAlignment.center,
    //             children: [
    //               Row(
    //                 children: [
    //                   Image.asset('assets/Logo.png'),
    //                   8.spaceX,
    //                   Text(
    //                     'Aisha Ecommerce',
    //                     style: CHIStyles.displayXsSemiBoldStyle,
    //                   )
    //                 ],
    //               ),
    //               Text(
    //                 'Shop top brands online and in-store',
    //                 maxLines: 2,
    //                 style: CHIStyles.displayXsBoldStyle.copyWith(fontSize: 36),
    //               ),
    //               Text(
    //                 'Embark on an exclusive shopping journey where premier brands converge both online and in-store. From cutting-edge electronics to fashion-forward apparel, our curated selection ensures you access the pinnacle of quality and innovation. Elevate your style and tech game with us!',
    //                 style: CHIStyles.mdNormalStyle,
    //               )
    //             ],
    //           ),
    //         ),
    //       ),
    //     )
    //   ],
    // );
  }
}

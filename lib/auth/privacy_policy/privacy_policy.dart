import 'package:flutter/material.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

class PrivacyPolicyVU extends StatelessWidget {
  const PrivacyPolicyVU({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CHIAppBar(
        // leading: BackButton(),
        automaticallyImplyLeading: false,
        title: 'Privacy Policy',
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: 16.padAll,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'As we understand the importance of protecting your personal information, our Privacy Policy outlines types of personal information we may collect from you and how we may use and protect it.\n',
                style: CHIStyles.smNormalStyle,
                textAlign: TextAlign.left,
              ),
              Text(
                'When you make a purchase, we may collect certain personal information from you, such as your name, email address, phone number, shipping address, and payment information. We may also collect information about your browser, and IP address.\n',
                style: CHIStyles.smNormalStyle,
                textAlign: TextAlign.left,
              ),
              Text(
                'We may use your personal information to:\n',
                style: CHIStyles.mdSemiBoldStyle,
                textAlign: TextAlign.left,
              ),
              Text(
                '1.   Process your orders and payments\n'
                '2.   Communicate with you about your orders and provide customer support\n'
                '3.   Personalize your shopping experience\n'
                '4.   Analyze app usage and improve our app\n\n'
                'We may also share your personal information with third-party service providers who help us to process orders and payments, provide customer support, and analyze app usage. These users are obligated not to disclose or use the information for any other purpose.\n\n'
                'We take reasonable precautions to protect your personal information from unauthorized access, use, or disclosure. We use industry-standard encryption technology to secure your personal information during transmission and storage. We also limit access to your personal information to employees and only available to those who need it to perform their duties.\n'
                'Please note that despite all the precautions taken from our end, no method of transmission over the internet or electronic storage is 100% secure and reliable. Therefore, we cannot guarantee the absolute security of your data.\n\n'
                'You may choose not to provide certain personal information, but this may prevent you from using certain features of our app, such as making a purchase.\n'
                'We may update our Privacy Policy from time to time. We advise you to review these policies periodically for any changes.',
                style: CHIStyles.smNormalStyle,
                textAlign: TextAlign.left,
              )
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:ecommerce_frontend/router/router.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:chi_ui_kit/chi_ui_kit.dart';

import 'theme/themes.dart';

void main() {
  usePathUrlStrategy();
  if (kDebugMode) {
    ApiClient.create('http://192.168.1.105:3014/api/v1/');
  } else {
    ApiClient.create('https://abc.com/api/v1/');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.ecommerce();
    return MaterialApp.router(
      title: 'Lotusbyhina',
      theme: theme.darkTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}

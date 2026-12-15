import 'package:cleaning_customer_app/Resources/Routes.dart';
import 'package:flutter/material.dart';

import 'Resources/TTextTheme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Cleaning Customer  App',
      debugShowCheckedModeBanner: false,
      theme: TAppTheme.lightTheme,
      routerConfig: Routes.router,
    );
  }
}

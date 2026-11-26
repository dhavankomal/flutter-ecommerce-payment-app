import 'package:ecommerce_payment_app/core/theme/app_theme.dart';
import 'package:ecommerce_payment_app/features/shell/presentation/home_screen.dart';
import 'package:flutter/material.dart';

class CommerceApp extends StatelessWidget {
  const CommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Commerce Payments',
      theme: buildAppTheme(),
      home: const HomeScreen(),
    );
  }
}

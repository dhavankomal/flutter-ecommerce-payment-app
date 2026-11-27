import 'package:ecommerce_payment_app/features/authentication/presentation/screens/email_verification_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shell/presentation/home_screen.dart';
import '../providers/auth_providers.dart';
import 'auth_screen.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return authState.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) => Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Unable to check login status: $error'),
          ),
        ),
      ),
   data: (user) {
  if (user == null) {
    return const AuthScreen();
  }

  if (!user.emailVerified) {
    return const EmailVerificationScreen();
  }

  return const HomeScreen();
},
    );
  }
}

import 'package:ecommerce_payment_app/app.dart';
import 'package:ecommerce_payment_app/firebase_options.dart';
import 'package:ecommerce_payment_app/features/cart/data/seed/product_seed_service.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await ProductSeedService.seedProductsIfEmpty();

  runApp(
    const ProviderScope(
      child: CommerceApp(),
    ),
  );
}
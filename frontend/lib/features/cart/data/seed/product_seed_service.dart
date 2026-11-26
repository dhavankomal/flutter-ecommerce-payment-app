import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_payment_app/features/cart/data/product_seed_data.dart';
import 'package:flutter/material.dart';

class ProductSeedService {
  static Future<void> seedProductsIfEmpty() async {
    final firestore = FirebaseFirestore.instance;
    final batch = firestore.batch();

    int newProductsCount = 0;

    for (final product in ProductSeedData.products) {
      final productId = product['id'] as String;

      final docRef = firestore
          .collection('products')
          .doc(productId);

      // Check whether this particular product already exists.
      final existingDoc = await docRef.get();

      if (existingDoc.exists) {
        continue;
      }

      final data = Map<String, dynamic>.from(product)
        ..remove('id')
        ..['createdAt'] = FieldValue.serverTimestamp();

      batch.set(docRef, data);
      newProductsCount++;
    }

    if (newProductsCount > 0) {
      await batch.commit();
    }

    debugPrint('New products uploaded: $newProductsCount');
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_payment_app/features/products/data/models/product_model.dart';

class ProductRemoteDataSource {
  final FirebaseFirestore firestore;

  ProductRemoteDataSource({
    required this.firestore,
  });

  Future<List<ProductModel>> getProducts() async {
    try {
      final snapshot = await firestore
          .collection('products')
          .where('isAvailable', isEqualTo: true)
          .get();

      return snapshot.docs.map((document) {
        return ProductModel.fromFirestore(
          document.data(),
          document.id,
        );
      }).toList();
    } catch (e) {
      throw Exception('Failed to fetch products: $e');
    }
  }
}

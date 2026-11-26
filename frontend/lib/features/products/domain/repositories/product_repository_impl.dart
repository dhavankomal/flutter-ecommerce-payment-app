
import 'package:ecommerce_payment_app/features/products/datasources/product_remote_data_source.dart';
import 'package:ecommerce_payment_app/features/products/domain/entities/product.dart';
import 'package:ecommerce_payment_app/features/products/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<List<Product>> getProducts() async {
    return await remoteDataSource.getProducts();
  }
}
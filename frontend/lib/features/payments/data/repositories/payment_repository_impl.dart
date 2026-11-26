
import '../../domain/entities/payment_order.dart';
import '../../domain/repositories/payment_repository.dart';
import '../datasources/payment_remote_data_source.dart';
import '../models/create_order_request_model.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentRemoteDataSource remoteDataSource;

  PaymentRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<PaymentOrder> createOrder({
    required int amount,
    required String currency,
    String? receipt,
  }) async {
    final request = CreateOrderRequestModel(
      amount: amount,
      currency: currency,
      receipt: receipt,
    );

    return remoteDataSource.createOrder(request);
  }
}

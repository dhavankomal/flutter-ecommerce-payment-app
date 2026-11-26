
import 'package:dio/dio.dart';

import '../models/create_order_request_model.dart';
import '../models/payment_order_model.dart';

class PaymentRemoteDataSource {
  final Dio dio;

  PaymentRemoteDataSource({
    required this.dio,
  });

  Future<PaymentOrderModel> createOrder(
    CreateOrderRequestModel request,
  ) async {
    try {
      final response = await dio.post(
        '/api/payments/create-order',
        data: request.toJson(),
      );

      final responseData =
          response.data as Map<String, dynamic>;

      if (responseData['success'] != true) {
        throw Exception(
          responseData['message'] ?? 'Unable to create payment order',
        );
      }

      final data =
          responseData['data'] as Map<String, dynamic>;

      return PaymentOrderModel.fromJson(data);
    } on DioException catch (error) {
      final responseData = error.response?.data;

      final message = responseData is Map
          ? responseData['detail']?.toString() ??
              'Payment server error'
          : 'Unable to connect to payment server';

      throw Exception(message);
    }
  }
}

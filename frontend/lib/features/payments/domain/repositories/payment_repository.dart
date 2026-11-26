
import '../entities/payment_order.dart';

abstract class PaymentRepository {
  Future<PaymentOrder> createOrder({
    required int amount,
    required String currency,
    String? receipt,
  });
}

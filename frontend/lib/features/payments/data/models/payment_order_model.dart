
import '../../domain/entities/payment_order.dart';

class PaymentOrderModel extends PaymentOrder {
  const PaymentOrderModel({
    required super.orderId,
    required super.amount,
    required super.currency,
    required super.keyId,
  });

  factory PaymentOrderModel.fromJson(Map<String, dynamic> json) {
    return PaymentOrderModel(
      orderId: json['order_id'] as String,
      amount: (json['amount'] as num).toInt(),
      currency: json['currency'] as String,
      keyId: json['key_id'] as String,
    );
  }
}

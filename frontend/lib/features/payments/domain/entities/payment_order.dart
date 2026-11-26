
class PaymentOrder {
  final String orderId;
  final int amount;
  final String currency;
  final String keyId;

  const PaymentOrder({
    required this.orderId,
    required this.amount,
    required this.currency,
    required this.keyId,
  });
}

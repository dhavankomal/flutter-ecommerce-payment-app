

class CreateOrderRequestModel {
  final int amount;
  final String currency;
  final String? receipt;

  const CreateOrderRequestModel({
    required this.amount,
    this.currency = 'INR',
    this.receipt,
  });

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'currency': currency,
      if (receipt != null) 'receipt': receipt,
    };
  }
}

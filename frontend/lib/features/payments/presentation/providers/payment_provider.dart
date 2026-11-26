
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/datasources/payment_remote_data_source.dart';
import '../../data/repositories/payment_repository_impl.dart';
import '../../domain/entities/payment_order.dart';
import '../../domain/repositories/payment_repository.dart';

final dioClientProvider = Provider<DioClient>((ref) {
  return DioClient();
});

final paymentRemoteDataSourceProvider =
    Provider<PaymentRemoteDataSource>((ref) {
  final dio = ref.watch(dioClientProvider).dio;

  return PaymentRemoteDataSource(dio: dio);
});

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  return PaymentRepositoryImpl(
    remoteDataSource: ref.watch(paymentRemoteDataSourceProvider),
  );
});

final paymentOrderProvider =
    FutureProvider.family<PaymentOrder, int>((ref, amount) async {
  final repository = ref.watch(paymentRepositoryProvider);

  return repository.createOrder(
    amount: amount,
    currency: 'INR',
    receipt: 'demo_order_${DateTime.now().millisecondsSinceEpoch}',
  );
});

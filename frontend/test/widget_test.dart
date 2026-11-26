import 'package:ecommerce_payment_app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app shell shows the shop title', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: CommerceApp()));

    expect(find.text('E-Commerce Payments'), findsOneWidget);
    expect(find.text('Shop'), findsOneWidget);
  });
}

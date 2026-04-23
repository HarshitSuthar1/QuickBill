
import 'package:flutter_test/flutter_test.dart';
import 'package:quickbill/main.dart';

void main() {
  testWidgets('QuickBill app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const QuickBillApp());
    expect(find.text('QuickBill'), findsOneWidget);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:fnvisor_app/app.dart';

void main() {
  testWidgets('App shows FNVISOR title on splash', (WidgetTester tester) async {
    await tester.pumpWidget(const FnvisorApp());
    await tester.pump();
    expect(find.text('FNVISOR'), findsOneWidget);
  });
}

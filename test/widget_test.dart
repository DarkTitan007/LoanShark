import 'package:flutter_test/flutter_test.dart';
import 'package:loan_shark/main.dart';

void main() {
  testWidgets('Splash screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const LoanSharkApp());

    // Verify that the title 'LoanShark' is found on screen.
    expect(find.text('LoanShark'), findsOneWidget);
  });
}

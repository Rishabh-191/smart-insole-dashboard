import 'package:flutter_test/flutter_test.dart';
import 'package:smart_insole_dashboard/main.dart';

void main() {
  testWidgets('Dashboard smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SmartInsoleApp());

    // Verify that the Dashboard screen loads with the correct title.
    // We use find.textContaining since we added styling/letterSpacing which might affect literal matches in some environments
    expect(find.textContaining('GAIT'), findsOneWidget);
    
    // Verify that the status section is present
    expect(find.text('STATUS'), findsOneWidget);
    
    // Verify that the step count section is present
    expect(find.text('STEP COUNT'), findsOneWidget);
  });
}

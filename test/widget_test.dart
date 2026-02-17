import 'package:flutter_test/flutter_test.dart';

import 'package:farmers_companion/app.dart';

void main() {
  testWidgets('App renders smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FarmersCompanionApp());
    await tester.pumpAndSettle();

    // Verify the app renders without crashing
    expect(find.byType(FarmersCompanionApp), findsOneWidget);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pujasetu1/main.dart';

void main() {
  testWidgets('App splash screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    // Verify that the splash screen shows 'PujaSetu'.
    expect(find.text('PujaSetu'), findsOneWidget);
    expect(find.text('“शुभ आरंभ, शुभ परिणाम”'), findsOneWidget);

    // Settle the redirect timer and the subsequent transition to the role selection screen
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });
}

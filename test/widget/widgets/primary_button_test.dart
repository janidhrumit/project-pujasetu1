import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pujasetu1/core/widgets/primary_button.dart';

void main() {
  group('PrimaryButton Widget Tests', () {
    testWidgets('renders button label correctly', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              label: 'Book Puja Now',
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.text('Book Puja Now'), findsOneWidget);
    });

    testWidgets('triggers onPressed callback when tapped', (tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              label: 'Confirm Appointment',
              onPressed: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Confirm Appointment'));
      await tester.pump();

      expect(tapped, isTrue);
    });

    testWidgets('displays loading indicator when isLoading is true', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PrimaryButton(
              label: 'Saving Changes',
              isLoading: true,
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Saving Changes'), findsNothing);
    });
  });
}

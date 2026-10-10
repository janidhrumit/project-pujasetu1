import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pujasetu1/features/auth/presentation/role_selection_screen.dart';

void main() {
  group('RoleSelectionScreen Widget Tests', () {
    testWidgets('renders Welcome, Pandit card, and Devotee card without layout overflow', (tester) async {
      // Set test surface size
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: RoleSelectionScreen(),
          ),
        ),
      );

      expect(find.text('Welcome to PujaSetu'), findsOneWidget);
      expect(find.text('I am a Pandit Ji'), findsOneWidget);
      expect(find.text('I am a User'), findsOneWidget);
      expect(find.text('Are you a new User? Register Profile here'), findsOneWidget);
    });
  });
}

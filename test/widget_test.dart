import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:calender_app/main.dart';

void main() {
  testWidgets('CalendarApp splash screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CalendarApp());

    // Verify that the splash screen title is present.
    expect(find.text('Calendar Pro'), findsOneWidget);

    // Wait for splash screen timer to complete and navigate to MainNavigation
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Verify we navigated to My Calendar home screen
    expect(find.text('My Calendar'), findsOneWidget);
  });
}

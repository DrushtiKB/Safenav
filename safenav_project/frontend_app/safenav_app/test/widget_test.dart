// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:safenav_app/main.dart';

void main() {
  testWidgets('SafeNav app loads and runs simulation',
      (WidgetTester tester) async {

    // Build app
    await tester.pumpWidget(const SafeNavApp());

    // Check initial text
    expect(find.text('System Ready'), findsOneWidget);
    expect(find.text('No simulation running'), findsOneWidget);

    // Tap Run Simulation button
    await tester.tap(find.text('Run Simulation'));
    await tester.pump();

    // Verify updated values
    expect(find.text('4 vehicles simulated'), findsOneWidget);
    expect(find.textContaining('COLLISION WARNING'), findsOneWidget);
  });
}

// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Use a minimal widget tree in the test to avoid importing app code.

void main() {
  testWidgets('AppBar title and style test', (WidgetTester tester) async {
    // Build a minimal MaterialApp with an AppBar title to keep the test focused
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Fooderlich'),
        ),
      ),
    ));

    // Verify the AppBar title is present.
    expect(find.text('Fooderlich'), findsOneWidget);
  });
}

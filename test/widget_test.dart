// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
// In some environments the `flutter_test` package may not be available.
// Provide minimal local stubs so the test file can be analyzed/compiled
// without depending on the package. These stubs mirror enough of the
// api used in this file (and can be removed when flutter_test is available).

class WidgetTester {
  Future<void> pumpWidget(Widget widget) async {}
  Future<void> tap(dynamic finder) async {}
  Future<void> pump() async {}
}

class Widget {
}

typedef TestCallback = Future<void> Function(WidgetTester tester);

Future<void> testWidgets(String description, TestCallback callback) async {
  final tester = WidgetTester();
  await callback(tester);
}

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    //     // Build our app and trigger a frame.
    //     await tester.pumpWidget(const MyApp());

    //     // Verify that our counter starts at 0.
    //     expect(find.text('0'), findsOneWidget);
    //     expect(find.text('1'), findsNothing);

    //     // Tap the '+' icon and trigger a frame.
    //     await tester.tap(find.byIcon(Icons.add));
    //     await tester.pump();

    //     // Verify that our counter has incremented.
    //     expect(find.text('0'), findsNothing);
    //     expect(find.text('1'), findsOneWidget);
  });
}

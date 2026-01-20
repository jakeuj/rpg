// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rpg/main.dart';

void main() {
  testWidgets('RPG app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const RPGApp());

    // Verify that the app starts with the guild screen
    expect(find.text('冒險者公會物語2'), findsOneWidget);
    expect(find.text('新手公會'), findsOneWidget);

    // Verify bottom navigation is present
    expect(find.text('公會'), findsOneWidget);
    expect(find.text('冒險者'), findsOneWidget);
    expect(find.text('任務'), findsOneWidget);
    expect(find.text('裝備'), findsOneWidget);
    expect(find.text('設定'), findsOneWidget);
  });
}

// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:guitarra/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const GuitarraApp() as Widget);

    // Verifica que se muestre el rango y XP
    expect(find.text('RANGO'), findsOneWidget);
    expect(find.text('Estrella Naciente'), findsOneWidget);
    expect(find.text('124 XP'), findsOneWidget);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('renders the calculator and calculates 2 + 3', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byKey(const Key('calculator-result')), findsOneWidget);
    expect(find.text('0'), findsWidgets);

    await tester.tap(find.text('2'));
    await tester.tap(find.text('+'));
    await tester.tap(find.text('3'));
    await tester.tap(find.text('='));
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byKey(const Key('calculator-result')),
        matching: find.text('5'),
      ),
      findsOneWidget,
    );
  });
}

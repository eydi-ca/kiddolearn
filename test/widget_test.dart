import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learnit/main.dart';

void main() {
  testWidgets('KiddoLearn app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const LearnItApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
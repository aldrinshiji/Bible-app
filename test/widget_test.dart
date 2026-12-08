import 'package:flutter_test/flutter_test.dart';
import 'package:bible_app/main.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('Bible App starts successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const BibleApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}

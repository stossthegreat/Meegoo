import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:meego/main.dart';

void main() {
  testWidgets('app boots without throwing', (WidgetTester tester) async {
    await tester.pumpWidget(const MeegoApp());
    await tester.pump();
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}

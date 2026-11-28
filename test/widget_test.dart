import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:demo_0/main.dart';

void main() {
  // Functional check: conversion button must apply the EUR -> TND rate (3.4).
  testWidgets('currency conversion renders and converts',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ConvertisseurApp());
    await tester.enterText(find.byType(TextField), '10');
    await tester.ensureVisible(find.text('CONVERT'));
    await tester.tap(find.text('CONVERT'));
    await tester.pumpAndSettle();
    expect(find.textContaining('34.000'), findsOneWidget);
  });
}

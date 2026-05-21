import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:telkom_maps/main.dart';

void main() {
  testWidgets(
    'Bandung Explore app loads successfully',
    (WidgetTester tester) async {

      await tester.pumpWidget(
        const BandungExploreApp(),
      );

      expect(
        find.byType(MaterialApp),
        findsOneWidget,
      );

      expect(
        find.text('Bandung Explore'),
        findsOneWidget,
      );

      expect(
        find.text('Explore Braga'),
        findsOneWidget,
      );
    },
  );
}
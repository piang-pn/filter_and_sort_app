import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:filter_and_sort_app/data/dummy_products.dart';
import 'package:filter_and_sort_app/main.dart';
import 'package:filter_and_sort_app/pages/checkout.dart';
import 'package:filter_and_sort_app/pages/filter_sort.dart';
import 'package:filter_and_sort_app/pages/profile.dart';
import 'package:filter_and_sort_app/ui/responsive.dart';

/// Sets a logical screen size (the tests run at 3x pixel density).
void _setScreen(WidgetTester tester, Size logicalSize) {
  tester.view.physicalSize = logicalSize * 3.0;
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

int _gridColumns(WidgetTester tester) {
  final GridView grid = tester.widget<GridView>(find.byType(GridView));
  final SliverGridDelegateWithFixedCrossAxisCount delegate =
      grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
  return delegate.crossAxisCount;
}

void main() {
  group('catalogue grid adapts to the window width', () {
    testWidgets('phone keeps the original two columns', (
      WidgetTester tester,
    ) async {
      _setScreen(tester, const Size(360, 800));
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      expect(_gridColumns(tester), 2);
      expect(tester.takeException(), isNull);
    });

    testWidgets('tablet gets three columns', (WidgetTester tester) async {
      _setScreen(tester, const Size(800, 1000));
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      expect(_gridColumns(tester), 3);
      expect(tester.takeException(), isNull);
    });

    testWidgets('desktop gets five columns', (WidgetTester tester) async {
      _setScreen(tester, const Size(1400, 900));
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      expect(_gridColumns(tester), 5);
      expect(tester.takeException(), isNull);
    });

    testWidgets('catalogue width is capped instead of stretching', (
      WidgetTester tester,
    ) async {
      _setScreen(tester, const Size(1600, 900));
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      final double gridWidth = tester.getSize(find.byType(GridView)).width;
      expect(gridWidth, lessThanOrEqualTo(kCatalogMaxWidth));
    });

    testWidgets('narrow phone still lays out without overflow', (
      WidgetTester tester,
    ) async {
      _setScreen(tester, const Size(320, 640));
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      expect(find.text('24 items'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('landscape phone keeps the grid scrollable', (
      WidgetTester tester,
    ) async {
      _setScreen(tester, const Size(800, 360));
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      expect(_gridColumns(tester), 3);
      expect(tester.takeException(), isNull);
    });
  });

  group('form screens stay centred on wide windows', () {
    testWidgets('filter page caps the content width', (
      WidgetTester tester,
    ) async {
      _setScreen(tester, const Size(1200, 900));
      await tester.pumpWidget(
        MaterialApp(home: FilterSortPage(countMatches: (_) => 24)),
      );
      await tester.pumpAndSettle();

      final double sliderWidth = tester.getSize(find.byType(RangeSlider)).width;
      expect(sliderWidth, lessThanOrEqualTo(kContentMaxWidth - 40));
      expect(tester.takeException(), isNull);
    });

    testWidgets('checkout renders at tablet width', (
      WidgetTester tester,
    ) async {
      _setScreen(tester, const Size(900, 1000));
      await tester.pumpWidget(
        MaterialApp(home: CheckoutPage(product: dummyProducts.first)),
      );
      await tester.pumpAndSettle();

      expect(find.text('Pay Now'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('profile renders at tablet width', (WidgetTester tester) async {
      _setScreen(tester, const Size(900, 1000));
      await tester.pumpWidget(const MaterialApp(home: ProfilePage()));
      await tester.pumpAndSettle();

      expect(find.text('My Bini PiangSigma'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}

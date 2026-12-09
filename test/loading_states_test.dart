import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:men_store/core/widgets/app_state_view.dart';
import 'package:men_store/features/account/widgets/address_shimmer.dart';
import 'package:men_store/features/cart/widgets/cart_view_shimmer.dart';
import 'package:men_store/features/home/widgets/categories_shimmer.dart';
import 'package:men_store/features/home/widgets/products_grid_shimmer.dart';
import 'package:shimmer/shimmer.dart';

void main() {
  const placeholders = <String, Widget>{
    'categories': CategoriesShimmer(),
    'products': CustomScrollView(slivers: [ProductsGridShimmer()]),
    'cart': CartViewShimmer(),
    'address': AddressShimmer(),
  };

  for (final MapEntry(key: name, value: placeholder) in placeholders.entries) {
    testWidgets('$name placeholder shimmers and fits a small phone', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(MaterialApp(home: Scaffold(body: placeholder)));

      expect(find.byType(Shimmer), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('error state action calls back', (tester) async {
    var retries = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: AppStateView(
          icon: Icons.wifi_off,
          message: 'Offline',
          onAction: () => retries++,
        ),
      ),
    );

    await tester.tap(find.text('Try again'));

    expect(retries, 1);
  });

  testWidgets('empty state does not overflow a very short space', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Center(
          child: SizedBox(
            height: 100,
            child: AppStateView(icon: Icons.inbox, message: 'Nothing here'),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });
}

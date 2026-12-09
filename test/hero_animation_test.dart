import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:men_store/features/auth/login/views/login_view.dart';
import 'package:men_store/features/home/models/category_model.dart';
import 'package:men_store/features/home/models/product_model.dart';
import 'package:men_store/features/home/widgets/product_card.dart';
import 'package:men_store/features/splash/presentation/views/splash_view.dart';

void main() {
  testWidgets('product image and price fly to details and back', (tester) async {
    debugNetworkImageHttpClientProvider = _FakeHttpClient.new;
    final product = ProductModel(
      id: 1,
      title: 'Shirt',
      slug: 'shirt',
      price: 19.99,
      description: 'A shirt',
      category: CategoryModel.fromString('mens-shirts', 0),
      images: const ['https://example.com/shirt.png'],
      creationAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );
    await tester.pumpWidget(
      MaterialApp(
        // A looping shimmer would keep pumpAndSettle from ever returning.
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: child!,
        ),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 160,
              height: 260,
              child: ProductCard(product: product),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Shirt'));
    await _pumpMidFlight(tester);
    // Only a flight puts a FittedBox around the price.
    expect(find.widgetWithText(FittedBox, r'$ 19.99'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('Details'), findsOneWidget);

    await tester.pageBack();
    await _pumpMidFlight(tester);
    expect(find.widgetWithText(FittedBox, r'$ 19.99'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('Details'), findsNothing);

    debugNetworkImageHttpClientProvider = null;
  });

  testWidgets('splash, onboarding and login buttons and badge fly between screens', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SplashView()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await _pumpMidFlight(tester);
    // Without a flight both screens would show their own badge and button.
    expect(find.text('Get Started'), findsNothing);
    expect(find.byIcon(Icons.checkroom_outlined), findsOneWidget);
    expect(find.byIcon(Icons.shopping_bag_outlined), findsNothing);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginView), findsOneWidget);

    await tester.tapOnText(find.textRange.ofSubstring('Join'));
    await _pumpMidFlight(tester);
    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Sign in'), findsNothing);
    await tester.pumpAndSettle();

    await tester.ensureVisible(
      find.textContaining('Log In', findRichText: true),
    );
    await tester.pumpAndSettle();
    await tester.tapOnText(find.textRange.ofSubstring('Log In'));
    await _pumpMidFlight(tester);
    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Create Account'), findsNothing);
    await tester.pumpAndSettle();
  });
}

Future<void> _pumpMidFlight(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
}

/// Serves a 1x1 PNG so `Image.network` works without a network.
class _FakeHttpClient implements HttpClient {
  @override
  Future<HttpClientRequest> getUrl(Uri url) async => _FakeRequest();

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _FakeRequest implements HttpClientRequest {
  @override
  Future<HttpClientResponse> close() async => _FakeResponse();

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _FakeResponse extends Stream<List<int>> implements HttpClientResponse {
  static final List<int> _png = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
  );

  @override
  int get statusCode => HttpStatus.ok;

  @override
  int get contentLength => _png.length;

  @override
  HttpClientResponseCompressionState get compressionState =>
      HttpClientResponseCompressionState.notCompressed;

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int> event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) => Stream<List<int>>.value(_png).listen(
    onData,
    onError: onError,
    onDone: onDone,
    cancelOnError: cancelOnError,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

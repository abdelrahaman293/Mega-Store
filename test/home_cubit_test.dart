import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:men_store/features/home/cubits/home_cubit.dart';

void main() {
  late _RecordingAdapter adapter;
  late HomeCubit cubit;

  setUp(() {
    adapter = _RecordingAdapter();
    cubit = HomeCubit(dio: Dio()..httpClientAdapter = adapter);
  });

  tearDown(() => cubit.close());

  test('retry reloads the category that was selected', () async {
    await cubit.getProductByCategory('mens-shirts');
    await cubit.retry();

    expect(adapter.paths.last, endsWith('products/category/mens-shirts'));
  });

  test('retry loads all products when no category was selected', () async {
    await cubit.getProducts();
    await cubit.retry();

    expect(adapter.paths.last, endsWith('products'));
  });
}

class _RecordingAdapter implements HttpClientAdapter {
  final List<String> paths = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    paths.add(options.path);
    return ResponseBody.fromString(
      '{"products": []}',
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

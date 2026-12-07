import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:language_nerd_tools/data/services/stroke_data_service.dart';

/// Serves the real radicals asset from disk.
class _FileAssetBundle extends CachingAssetBundle {
  int loads = 0;

  @override
  Future<ByteData> load(String key) async {
    loads++;
    final bytes = File(key).readAsBytesSync();
    return ByteData.sublistView(bytes);
  }
}

const _niJson = {
  'strokes': ['M 0 0 L 100 100 Z', 'M 0 0 L 200 200 Z'],
  'medians': [
    [
      [0, 0],
      [100, 100],
    ],
    [
      [0, 0],
      [200, 200],
    ],
  ],
};

void main() {
  late _FileAssetBundle bundle;
  late List<Uri> requests;

  setUp(() {
    bundle = _FileAssetBundle();
    requests = [];
  });

  MockClient client(int Function() status) => MockClient((req) async {
        requests.add(req.url);
        final code = status();
        return code == 200
            ? http.Response.bytes(utf8.encode(jsonEncode(_niJson)), 200)
            : http.Response('not found', code);
      });

  test('a bundled radical makes no HTTP call', () async {
    final service = StrokeDataService(bundle: bundle, client: client(() => 200));
    final data = await service.load('口');
    expect(data.character, '口');
    expect(data.strokes, hasLength(3));
    expect(requests, isEmpty);
  });

  test('a miss fetches the URL-encoded character from the CDN', () async {
    final service = StrokeDataService(bundle: bundle, client: client(() => 200));
    final data = await service.load('你');
    expect(data.strokes, hasLength(2));
    expect(
      requests.single.toString(),
      'https://cdn.jsdelivr.net/npm/hanzi-writer-data@2.0.1/%E4%BD%A0.json',
    );
  });

  test('a 404 throws StrokeDataUnavailableException', () async {
    final service = StrokeDataService(bundle: bundle, client: client(() => 404));
    await expectLater(
      service.load('你'),
      throwsA(isA<StrokeDataUnavailableException>()),
    );
  });

  test('a network error throws StrokeDataUnavailableException', () async {
    final service = StrokeDataService(
      bundle: bundle,
      client: MockClient((_) async => throw http.ClientException('offline')),
    );
    await expectLater(
      service.load('你'),
      throwsA(isA<StrokeDataUnavailableException>()),
    );
  });

  test('a second load is served from memory', () async {
    final service = StrokeDataService(bundle: bundle, client: client(() => 200));
    final first = await service.load('你');
    final second = await service.load('你');
    expect(identical(first, second), isTrue);
    expect(requests, hasLength(1));
    await service.load('口');
    await service.load('一');
    expect(bundle.loads, 1, reason: 'the asset is decoded once');
  });

  test('a failure is not cached: a retry can succeed', () async {
    var status = 404;
    final service = StrokeDataService(bundle: bundle, client: client(() => status));
    await expectLater(
      service.load('你'),
      throwsA(isA<StrokeDataUnavailableException>()),
    );
    status = 200;
    final data = await service.load('你');
    expect(data.strokes, hasLength(2));
    expect(requests, hasLength(2));
  });
}

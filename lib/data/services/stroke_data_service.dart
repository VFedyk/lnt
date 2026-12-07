import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import '../../domain/hanzi_writer/character_stroke_data.dart';

/// Thrown when stroke data for [character] is neither bundled nor
/// downloadable.
class StrokeDataUnavailableException implements Exception {
  final String character;
  final Object? cause;

  const StrokeDataUnavailableException(this.character, [this.cause]);

  @override
  String toString() =>
      'StrokeDataUnavailableException($character${cause == null ? '' : ': $cause'})';
}

/// Loads Hanzi Writer stroke data (hanzi-writer-data 2.0.1).
///
/// The 214 Kangxi radicals are bundled in [radicalsAsset], so radical writing
/// works offline. Any other character falls back to the jsDelivr CDN.
/// Results are cached in memory only; failures are never cached. No `dart:io`,
/// so this compiles for Web.
class StrokeDataService {
  static const radicalsAsset = 'assets/hanzi/radicals.json';
  static const _timeout = Duration(seconds: 10);

  final AssetBundle? _bundle;
  final http.Client? _client;
  final String cdnBase;

  Future<Map<String, dynamic>>? _assetFuture;
  final Map<String, CharacterStrokeData> _cache = {};

  StrokeDataService({
    AssetBundle? bundle,
    http.Client? client,
    this.cdnBase = 'https://cdn.jsdelivr.net/npm/hanzi-writer-data@2.0.1',
  })  : _bundle = bundle,
        _client = client;

  AssetBundle get _assets => _bundle ?? rootBundle;

  Future<CharacterStrokeData> load(String character) async {
    final cached = _cache[character];
    if (cached != null) return cached;

    final bundled = await _loadAsset();
    final CharacterStrokeData data;
    final json = bundled[character];
    if (json is Map<String, dynamic>) {
      data = CharacterStrokeData.fromJson(character, json);
    } else {
      data = await _fetch(character);
    }
    _cache[character] = data;
    return data;
  }

  /// Decodes the bundled asset once. A failed decode is dropped so the next
  /// call retries; if the asset cannot be read at all, behave as if it were
  /// empty so the CDN fallback still works.
  Future<Map<String, dynamic>> _loadAsset() async {
    final future = _assetFuture ??= _assets
        .loadString(radicalsAsset, cache: false)
        .then((s) => jsonDecode(s) as Map<String, dynamic>);
    try {
      return await future;
    } catch (_) {
      if (identical(_assetFuture, future)) _assetFuture = null;
      return const {};
    }
  }

  Future<CharacterStrokeData> _fetch(String character) async {
    final url = Uri.parse('$cdnBase/${Uri.encodeComponent(character)}.json');
    final client = _client ?? http.Client();
    try {
      final response = await client.get(url).timeout(_timeout);
      if (response.statusCode != 200) {
        throw StrokeDataUnavailableException(
          character,
          'HTTP ${response.statusCode}',
        );
      }
      return CharacterStrokeData.fromJson(
        character,
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>,
      );
    } on StrokeDataUnavailableException {
      rethrow;
    } catch (e) {
      throw StrokeDataUnavailableException(character, e);
    } finally {
      if (_client == null) client.close();
    }
  }
}

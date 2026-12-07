import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:language_nerd_tools/domain/hanzi_writer/character_stroke_data.dart';
import 'package:language_nerd_tools/domain/hanzi_writer/hw_point.dart';
import 'package:language_nerd_tools/domain/hanzi_writer/stroke_matcher.dart';

/// Parity with Hanzi Writer 3.5.0's `strokeMatches`. The fixture was produced
/// by running the original TypeScript (tool/hanzi_writer/gen_fixtures.mts).
/// Every mismatch is a porting bug: never loosen a threshold to pass a case.
void main() {
  test('strokeMatches agrees with Hanzi Writer 3.5.0 on every golden case', () {
    final fixture = jsonDecode(
      utf8.decode(
        GZipCodec().decode(
          File('test/fixtures/stroke_match_golden.json.gz').readAsBytesSync(),
        ),
      ),
    ) as Map<String, dynamic>;
    final radicals = jsonDecode(
      File('assets/hanzi/radicals.json').readAsStringSync(),
    ) as Map<String, dynamic>;

    final characters = <String, CharacterStrokeData>{};
    final cases = fixture['cases'] as List;
    expect(cases, hasLength(14378));

    final mismatches = <String>[];
    var mismatchCount = 0;
    for (final raw in cases) {
      final c = raw as Map<String, dynamic>;
      final char = c['char'] as String;
      final character = characters.putIfAbsent(
        char,
        () => CharacterStrokeData.fromJson(
          char,
          radicals[char] as Map<String, dynamic>,
        ),
      );
      final points = <HwPoint>[
        for (final p in c['points'] as List)
          (
            x: ((p as List)[0] as num).toDouble(),
            y: (p[1] as num).toDouble(),
          ),
      ];
      final leniency = (c['leniency'] as num).toDouble();
      final isOutlineVisible = c['isOutlineVisible'] as bool;
      final result = strokeMatches(
        points,
        character,
        c['strokeNum'] as int,
        leniency: leniency,
        isOutlineVisible: isOutlineVisible,
      );
      final expectedMatch = c['isMatch'] as bool;
      final expectedBackwards = c['isStrokeBackwards'] as bool;
      if (result.isMatch != expectedMatch ||
          result.isStrokeBackwards != expectedBackwards) {
        mismatchCount++;
        if (mismatches.length < 20) {
          mismatches.add(
            '$char stroke ${c['strokeNum']} ${c['variant']} '
            '(leniency $leniency, outline $isOutlineVisible): expected '
            'isMatch=$expectedMatch backwards=$expectedBackwards, got '
            'isMatch=${result.isMatch} backwards=${result.isStrokeBackwards}',
          );
        }
      }
    }

    if (mismatchCount > 0) {
      fail(
        '$mismatchCount of ${cases.length} cases differ from Hanzi Writer '
        '(first ${mismatches.length}):\n${mismatches.join('\n')}',
      );
    }
  });
}

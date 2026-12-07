import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:language_nerd_tools/domain/hanzi_writer/character_stroke_data.dart';

void main() {
  late Map<String, dynamic> radicals;

  setUpAll(() {
    radicals = jsonDecode(File('assets/hanzi/radicals.json').readAsStringSync())
        as Map<String, dynamic>;
  });

  test('parses 一 from the bundled asset', () {
    final data = CharacterStrokeData.fromJson(
      '一',
      radicals['一'] as Map<String, dynamic>,
    );
    expect(data.character, '一');
    expect(data.strokes, hasLength(1));
    expect(data.strokes.single.points, hasLength(5));
    expect(data.strokes.single.points.first, (x: 121.0, y: 393.0));
    expect(data.strokes.single.path, startsWith('M '));
  });

  test('a strokes/medians length mismatch throws FormatException', () {
    expect(
      () => CharacterStrokeData.fromJson('x', {
        'strokes': ['M 0 0 L 1 1 Z', 'M 0 0 L 2 2 Z'],
        'medians': [
          [
            [0, 0],
            [1, 1],
          ],
        ],
      }),
      throwsFormatException,
    );
  });

  test('missing strokes or medians throws FormatException', () {
    expect(
      () => CharacterStrokeData.fromJson('x', {'strokes': <String>[]}),
      throwsFormatException,
    );
  });

  test('radStrokes is optional and marks radical strokes when present', () {
    Map<String, dynamic> json({List<int>? rad}) => {
          'strokes': ['M 0 0 L 1 1 Z', 'M 0 0 L 2 2 Z'],
          'medians': [
            [
              [0, 0],
              [1, 1],
            ],
            [
              [0, 0],
              [2.5, 2],
            ],
          ],
          'radStrokes': ?rad,
        };
    final without = CharacterStrokeData.fromJson('x', json());
    expect(without.strokes.map((s) => s.isInRadical), [false, false]);
    expect(without.strokes[1].points.last, (x: 2.5, y: 2.0));

    final withRad = CharacterStrokeData.fromJson('x', json(rad: [1]));
    expect(withRad.strokes.map((s) => s.isInRadical), [false, true]);
  });
}

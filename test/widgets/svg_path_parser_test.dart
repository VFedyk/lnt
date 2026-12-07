import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:language_nerd_tools/presentation/widgets/shared/stroke_quiz/svg_path_parser.dart';

void main() {
  late Map<String, dynamic> radicals;

  setUpAll(() {
    radicals = jsonDecode(File('assets/hanzi/radicals.json').readAsStringSync())
        as Map<String, dynamic>;
  });

  test("一's path parses to non-empty bounds inside the character box", () {
    final path = parseHanziSvgPath(
      ((radicals['一'] as Map)['strokes'] as List).first as String,
    );
    final b = path.getBounds();
    expect(b.isEmpty, isFalse);
    expect(b.left, greaterThanOrEqualTo(0));
    expect(b.top, greaterThanOrEqualTo(0));
    expect(b.right, lessThanOrEqualTo(1024));
    expect(b.bottom, lessThanOrEqualTo(1024));
  });

  test('every path in radicals.json parses', () {
    var count = 0;
    for (final entry in radicals.values) {
      for (final d in (entry as Map)['strokes'] as List) {
        parseHanziSvgPath(d as String);
        count++;
      }
    }
    expect(count, 1216);
  });

  test('relative and unsupported commands throw FormatException', () {
    expect(() => parseHanziSvgPath('m 1 2'), throwsFormatException);
    expect(() => parseHanziSvgPath('M 0 0 H 10'), throwsFormatException);
    expect(() => parseHanziSvgPath('M 0 0 L 10'), throwsFormatException);
    expect(() => parseHanziSvgPath('1 2'), throwsFormatException);
  });

  test('numbers, exponents and implicit lineTo after M', () {
    final b = parseHanziSvgPath('M 0 0 10 -5 L 1e1 2.5e1 Z').getBounds();
    expect(b.left, 0);
    expect(b.top, -5);
    expect(b.right, 10);
    expect(b.bottom, 25);
  });
}

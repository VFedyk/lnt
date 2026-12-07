import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:language_nerd_tools/domain/hanzi_writer/geometry.dart';
import 'package:language_nerd_tools/domain/hanzi_writer/hw_point.dart';

void main() {
  const List<HwPoint> curve = [
    (x: 121, y: 393),
    (x: 193, y: 372),
    (x: 417, y: 402),
    (x: 827, y: 434),
    (x: 920, y: 401),
  ];
  const List<HwPoint> other = [
    (x: 100, y: 380),
    (x: 500, y: 420),
    (x: 900, y: 390),
  ];

  test('frechetDist of a curve with itself is 0', () {
    expect(frechetDist(curve, curve), 0);
  });

  test('frechetDist is symmetric', () {
    expect(frechetDist(curve, other), frechetDist(other, curve));
  });

  test('outlineCurve returns 30 points keeping the first and last', () {
    final out = outlineCurve(curve);
    expect(out, hasLength(30));
    expect(out.first, curve.first);
    expect(out.last, curve.last);
  });

  test('normalizeCurve is centred on the origin', () {
    // The mean is taken over the 30 outline points before subdivision, so
    // the subdivided result is only approximately centred.
    final outlined = outlineCurve(curve);
    final meanX = average([for (final p in outlined) p.x]);
    final meanY = average([for (final p in outlined) p.y]);
    final norm = normalizeCurve(curve);
    expect(norm.first.x, closeTo((outlined.first.x - meanX) / _scale(outlined), 1e-9));
    expect(norm.first.y, closeTo((outlined.first.y - meanY) / _scale(outlined), 1e-9));
    expect(average([for (final p in norm) p.x]).abs(), lessThan(0.1));
    expect(average([for (final p in norm) p.y]).abs(), lessThan(0.1));
  });

  test('subdivideCurve leaves no segment longer than maxLen', () {
    final norm = normalizeCurve(curve);
    for (var i = 1; i < norm.length; i++) {
      expect(distance(norm[i], norm[i - 1]), lessThanOrEqualTo(0.05 + 1e-9));
    }
  });

  test('rotate by 0 is the identity', () {
    expect(rotate(curve, 0), curve);
  });

  test('extendStart moves the start back along the first segment', () {
    const List<HwPoint> line = [(x: 100, y: 100), (x: 200, y: 100), (x: 200, y: 300)];
    final extended = extendStart(line, 50);
    expect(extended.first.x, closeTo(50, 1e-9));
    expect(extended.first.y, closeTo(100, 1e-9));
    expect(extended.sublist(1), line.sublist(1));
  });

  test('average of an empty list is NaN, as in JS', () {
    expect(average(const []).isNaN, isTrue);
  });
}

double _scale(List<HwPoint> outlined) {
  final meanX = average([for (final p in outlined) p.x]);
  final meanY = average([for (final p in outlined) p.y]);
  final a = subtract(outlined.first, (x: meanX, y: meanY));
  final b = subtract(outlined.last, (x: meanX, y: meanY));
  return math.sqrt((a.x * a.x + a.y * a.y + b.x * b.x + b.y * b.y) / 2);
}

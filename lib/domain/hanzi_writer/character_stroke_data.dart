// Ported from Hanzi Writer 3.5.0 (https://github.com/chanind/hanzi-writer),
// Copyright (c) 2014 David Chanin, MIT License. See assets/hanzi/HANZI_WRITER_LICENSE.txt.
//
// src/models/Stroke.ts, src/models/Character.ts and src/parseCharData.ts.

import 'dart:math' as math;

import 'geometry.dart';
import 'hw_point.dart';

/// One stroke of a character: its outline (SVG path, rendered by the
/// presentation layer) and its median (the centre line the matcher uses).
class StrokeData {
  final int strokeNum;

  /// Raw SVG path (absolute `M`/`L`/`Q`/`C`/`Z`) in character space.
  final String path;

  /// The stroke's median.
  final List<HwPoint> points;
  final bool isInRadical;

  StrokeData({
    required this.strokeNum,
    required this.path,
    required this.points,
    this.isInRadical = false,
  });

  HwPoint get startingPoint => points[0];
  HwPoint get endingPoint => points[points.length - 1];

  late final double length = curveLength(points);

  /// Consecutive differences along the median (`Stroke.getVectors`).
  late final List<HwPoint> vectors = [
    for (var i = 1; i < points.length; i++) subtract(points[i], points[i - 1]),
  ];

  /// Smallest distance from [point] to any median point (`getDistance`).
  double distanceTo(HwPoint point) {
    var min = double.infinity;
    for (final strokePoint in points) {
      min = math.min(min, distance(strokePoint, point));
    }
    return min;
  }

  /// `getAverageDistance`.
  double averageDistance(List<HwPoint> pts) {
    var totalDist = 0.0;
    for (final p in pts) {
      totalDist = totalDist + distanceTo(p);
    }
    return totalDist / pts.length;
  }
}

class CharacterStrokeData {
  final String character;
  final List<StrokeData> strokes;

  const CharacterStrokeData(this.character, this.strokes);

  /// Parses one hanzi-writer-data JSON object
  /// (`{strokes: [path…], medians: [[[x, y]…]…], radStrokes?: [int…]}`).
  ///
  /// Throws [FormatException] when `strokes` and `medians` are missing or
  /// have different lengths.
  factory CharacterStrokeData.fromJson(
    String character,
    Map<String, dynamic> json,
  ) {
    final strokes = json['strokes'];
    final medians = json['medians'];
    if (strokes is! List || medians is! List) {
      throw FormatException(
        'Stroke data for "$character" has no strokes/medians',
      );
    }
    if (strokes.length != medians.length) {
      throw FormatException(
        'Stroke data for "$character" has ${strokes.length} strokes but '
        '${medians.length} medians',
      );
    }
    final radStrokes = json['radStrokes'];
    final radicalSet = <int>{
      if (radStrokes is List)
        for (final n in radStrokes) (n as num).toInt(),
    };

    return CharacterStrokeData(character, [
      for (var i = 0; i < strokes.length; i++)
        StrokeData(
          strokeNum: i,
          path: strokes[i] as String,
          points: [
            for (final p in medians[i] as List)
              (
                x: ((p as List)[0] as num).toDouble(),
                y: (p[1] as num).toDouble(),
              ),
          ],
          isInRadical: radicalSet.contains(i),
        ),
    ]);
  }
}

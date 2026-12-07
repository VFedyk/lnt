// Ported from Hanzi Writer 3.5.0 (https://github.com/chanind/hanzi-writer),
// Copyright (c) 2014 David Chanin, MIT License. See assets/hanzi/HANZI_WRITER_LICENSE.txt.
//
// One-to-one port of src/strokeMatches.ts. It must stay in exact parity with
// the original: test/domain/hanzi_writer/stroke_matcher_golden_test.dart runs
// 14,378 cases produced by the JS implementation. Never tune a threshold to
// make a case pass — a mismatch is a porting bug.

import 'dart:math' as math;

import 'character_stroke_data.dart';
import 'geometry.dart';
import 'hw_point.dart';

const double kAvgDistThreshold = 350; // bigger = more lenient
const double kCosineSimilarityThreshold = 0; // -1 to 1, smaller = more lenient
const double kStartAndEndDistThreshold = 250; // bigger = more lenient
const double kFrechetThreshold = 0.4; // bigger = more lenient
const double kMinLenThreshold = 0.35; // smaller = more lenient

const List<double> kShapeFitRotations = [
  math.pi / 16,
  math.pi / 32,
  0,
  (-1 * math.pi) / 32,
  (-1 * math.pi) / 16,
];

class StrokeMatchResult {
  final bool isMatch;
  final bool isStrokeBackwards;

  const StrokeMatchResult(this.isMatch, this.isStrokeBackwards);

  @override
  String toString() =>
      'StrokeMatchResult(isMatch: $isMatch, isStrokeBackwards: $isStrokeBackwards)';
}

/// Whether [userPoints] (already in character space) match stroke
/// [strokeNum] of [character].
StrokeMatchResult strokeMatches(
  List<HwPoint> userPoints,
  CharacterStrokeData character,
  int strokeNum, {
  double leniency = 1,
  bool isOutlineVisible = false,
}) {
  assert(leniency > 0, 'leniency must be positive');
  final strokes = character.strokes;
  final points = _stripDuplicates(userPoints);

  if (points.length < 2) {
    return const StrokeMatchResult(false, false);
  }

  final match = _getMatchData(
    points,
    strokes[strokeNum],
    leniency: leniency,
    isOutlineVisible: isOutlineVisible,
  );

  if (!match.isMatch) {
    return StrokeMatchResult(match.isMatch, match.isStrokeBackwards);
  }

  // If a stroke the user hasn't drawn yet matches better, they probably drew
  // the wrong stroke.
  final avgDist = match.avgDist;
  var closestMatchDist = avgDist;

  for (var i = strokeNum + 1; i < strokes.length; i++) {
    final later = _getMatchData(
      points,
      strokes[i],
      leniency: leniency,
      isOutlineVisible: isOutlineVisible,
      checkBackwards: false,
    );
    if (later.isMatch && later.avgDist < closestMatchDist) {
      closestMatchDist = later.avgDist;
    }
  }

  // Rather than failing outright, reduce leniency by 0.3–0.6 depending on how
  // much better the other match is.
  if (closestMatchDist < avgDist) {
    final leniencyAdjustment =
        (0.6 * (closestMatchDist + avgDist)) / (2 * avgDist);
    final retry = _getMatchData(
      points,
      strokes[strokeNum],
      leniency: leniency * leniencyAdjustment,
      isOutlineVisible: isOutlineVisible,
    );
    return StrokeMatchResult(retry.isMatch, retry.isStrokeBackwards);
  }

  return StrokeMatchResult(match.isMatch, match.isStrokeBackwards);
}

bool _startAndEndMatches(
  List<HwPoint> points,
  StrokeData closestStroke,
  double leniency,
) {
  final startingDist = distance(closestStroke.startingPoint, points[0]);
  final endingDist =
      distance(closestStroke.endingPoint, points[points.length - 1]);
  return startingDist <= kStartAndEndDistThreshold * leniency &&
      endingDist <= kStartAndEndDistThreshold * leniency;
}

/// Direction of every segment of the polyline through [points].
List<HwPoint> _edgeVectors(List<HwPoint> points) {
  final vectors = <HwPoint>[];
  var lastPoint = points[0];
  for (var i = 1; i < points.length; i++) {
    final point = points[i];
    vectors.add(subtract(point, lastPoint));
    lastPoint = point;
  }
  return vectors;
}

bool _directionMatches(List<HwPoint> points, StrokeData stroke) {
  final edgeVectors = _edgeVectors(points);
  final strokeVectors = stroke.vectors;
  final similarities = [
    for (final edgeVector in edgeVectors)
      // JS `Math.max(...xs)`: -Infinity for an empty list, NaN if any is NaN.
      strokeVectors.fold<double>(
        double.negativeInfinity,
        (acc, strokeVector) =>
            math.max(acc, cosineSimilarity(strokeVector, edgeVector)),
      ),
  ];
  final avgSimilarity = average(similarities);
  return avgSimilarity > kCosineSimilarityThreshold;
}

bool _lengthMatches(List<HwPoint> points, StrokeData stroke, double leniency) {
  return (leniency * (curveLength(points) + 25)) / (stroke.length + 25) >=
      kMinLenThreshold;
}

List<HwPoint> _stripDuplicates(List<HwPoint> points) {
  if (points.length < 2) return points;
  final deduped = <HwPoint>[points[0]];
  for (var i = 1; i < points.length; i++) {
    final point = points[i];
    if (!pointsEqual(point, deduped[deduped.length - 1])) {
      deduped.add(point);
    }
  }
  return deduped;
}

bool _shapeFit(List<HwPoint> curve1, List<HwPoint> curve2, double leniency) {
  final normCurve1 = normalizeCurve(curve1);
  final normCurve2 = normalizeCurve(curve2);
  var minDist = double.infinity;
  for (final theta in kShapeFitRotations) {
    final dist = frechetDist(normCurve1, rotate(normCurve2, theta));
    if (dist < minDist) {
      minDist = dist;
    }
  }
  return minDist <= kFrechetThreshold * leniency;
}

({bool isMatch, bool isStrokeBackwards, double avgDist}) _getMatchData(
  List<HwPoint> points,
  StrokeData stroke, {
  required double leniency,
  required bool isOutlineVisible,
  bool checkBackwards = true,
}) {
  final avgDist = stroke.averageDistance(points);
  final distMod = isOutlineVisible || stroke.strokeNum > 0 ? 0.5 : 1.0;
  final withinDistThresh = avgDist <= kAvgDistThreshold * distMod * leniency;
  // Short circuit for faster matching (skips the backwards check too).
  if (!withinDistThresh) {
    return (isMatch: false, isStrokeBackwards: false, avgDist: avgDist);
  }
  final startAndEndMatch = _startAndEndMatches(points, stroke, leniency);
  final directionMatch = _directionMatches(points, stroke);
  final shapeMatch = _shapeFit(points, stroke.points, leniency);
  final lengthMatch = _lengthMatches(points, stroke, leniency);

  final isMatch = withinDistThresh &&
      startAndEndMatch &&
      directionMatch &&
      shapeMatch &&
      lengthMatch;

  if (checkBackwards && !isMatch) {
    final backwards = _getMatchData(
      points.reversed.toList(),
      stroke,
      leniency: leniency,
      isOutlineVisible: isOutlineVisible,
      checkBackwards: false,
    );
    if (backwards.isMatch) {
      return (isMatch: isMatch, isStrokeBackwards: true, avgDist: avgDist);
    }
  }

  return (isMatch: isMatch, isStrokeBackwards: false, avgDist: avgDist);
}

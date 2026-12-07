// Ported from Hanzi Writer 3.5.0 (https://github.com/chanind/hanzi-writer),
// Copyright (c) 2014 David Chanin, MIT License. See assets/hanzi/HANZI_WRITER_LICENSE.txt.
//
// One-to-one port of src/geometry.ts (plus utils.average). The stroke matcher
// must agree with the original bit for bit on the golden fixture, so keep the
// operation order of the TypeScript, including its NaN behaviour: Dart's
// `math.max`/`math.min` propagate NaN exactly like JS `Math.max`/`Math.min`.

import 'dart:math' as math;

import 'hw_point.dart';

/// `utils.average`. An empty list gives NaN, as JS `0 / 0` does.
double average(List<double> xs) {
  var sum = 0.0;
  for (final v in xs) {
    sum = v + sum;
  }
  return sum / xs.length;
}

HwPoint subtract(HwPoint p1, HwPoint p2) => (x: p1.x - p2.x, y: p1.y - p2.y);

/// JS `Math.pow(v, 2)`.
double _pow2(double v) => math.pow(v, 2).toDouble();

double magnitude(HwPoint p) => math.sqrt(_pow2(p.x) + _pow2(p.y));

double distance(HwPoint p1, HwPoint p2) => magnitude(subtract(p1, p2));

/// `equals`: exact comparison of both coordinates.
bool pointsEqual(HwPoint p1, HwPoint p2) => p1.x == p2.x && p1.y == p2.y;

/// `length`: total length of the polyline through [points].
double curveLength(List<HwPoint> points) {
  if (points.isEmpty) return 0;
  var lastPoint = points[0];
  var acc = 0.0;
  for (var i = 1; i < points.length; i++) {
    final point = points[i];
    final dist = distance(point, lastPoint);
    lastPoint = point;
    acc = acc + dist;
  }
  return acc;
}

double cosineSimilarity(HwPoint p1, HwPoint p2) {
  final rawDotProduct = p1.x * p2.x + p1.y * p2.y;
  return rawDotProduct / magnitude(p1) / magnitude(p2);
}

/// `_extendPointOnLine`: a new point on the line through [p1] and [p2],
/// [dist] beyond [p2] (p1, p2, result lie in that order for positive [dist]).
HwPoint extendPointOnLine(HwPoint p1, HwPoint p2, double dist) {
  final vect = subtract(p2, p1);
  final norm = dist / magnitude(vect);
  return (x: p2.x + norm * vect.x, y: p2.y + norm * vect.y);
}

/// Discrete Fréchet distance, using the original's two-column dynamic
/// programming layout. The longer curve is the outer loop; ties go to
/// [curve1].
double frechetDist(List<HwPoint> curve1, List<HwPoint> curve2) {
  final longCurve = curve1.length >= curve2.length ? curve1 : curve2;
  final shortCurve = curve1.length >= curve2.length ? curve2 : curve1;

  double calcVal(
    int i,
    int j,
    List<double> prevResultsCol,
    List<double> curResultsCol,
  ) {
    if (i == 0 && j == 0) {
      return distance(longCurve[0], shortCurve[0]);
    }

    if (i > 0 && j == 0) {
      return math.max(prevResultsCol[0], distance(longCurve[i], shortCurve[0]));
    }

    final lastResult = curResultsCol[curResultsCol.length - 1];

    if (i == 0 && j > 0) {
      return math.max(lastResult, distance(longCurve[0], shortCurve[j]));
    }

    return math.max(
      math.min(math.min(prevResultsCol[j], prevResultsCol[j - 1]), lastResult),
      distance(longCurve[i], shortCurve[j]),
    );
  }

  var prevResultsCol = <double>[];
  for (var i = 0; i < longCurve.length; i++) {
    final curResultsCol = <double>[];
    for (var j = 0; j < shortCurve.length; j++) {
      curResultsCol.add(calcVal(i, j, prevResultsCol, curResultsCol));
    }
    prevResultsCol = curResultsCol;
  }

  return prevResultsCol[shortCurve.length - 1];
}

/// Breaks up segments longer than [maxLen] into equal pieces of at most
/// [maxLen].
List<HwPoint> subdivideCurve(List<HwPoint> curve, {double maxLen = 0.05}) {
  final newCurve = <HwPoint>[...curve.take(1)];

  for (var k = 1; k < curve.length; k++) {
    final point = curve[k];
    final prevPoint = newCurve[newCurve.length - 1];
    final segLen = distance(point, prevPoint);
    if (segLen > maxLen) {
      final numNewPoints = (segLen / maxLen).ceil();
      final newSegLen = segLen / numNewPoints;
      for (var i = 0; i < numNewPoints; i++) {
        newCurve.add(extendPointOnLine(point, prevPoint, -1 * newSegLen * (i + 1)));
      }
    } else {
      newCurve.add(point);
    }
  }

  return newCurve;
}

/// Redraws the curve as [numPoints] points equally spaced along its length.
List<HwPoint> outlineCurve(List<HwPoint> curve, {int numPoints = 30}) {
  final curveLen = curveLength(curve);
  final segmentLen = curveLen / (numPoints - 1);
  final outlinePoints = <HwPoint>[curve[0]];
  final endPoint = curve[curve.length - 1];
  // JS works on `curve.slice(1)` and consumes it with `shift()`; a read index
  // into the same sequence does the same without the O(n) removal.
  final remainingCurvePoints = curve;
  var k = 1;

  for (var i = 0; i < numPoints - 2; i++) {
    var lastPoint = outlinePoints[outlinePoints.length - 1];
    var remainingDist = segmentLen;
    var outlinePointFound = false;
    while (!outlinePointFound) {
      final nextPointDist = distance(lastPoint, remainingCurvePoints[k]);
      if (nextPointDist < remainingDist) {
        remainingDist -= nextPointDist;
        lastPoint = remainingCurvePoints[k++];
      } else {
        final nextPoint = extendPointOnLine(
          lastPoint,
          remainingCurvePoints[k],
          remainingDist - nextPointDist,
        );
        outlinePoints.add(nextPoint);
        outlinePointFound = true;
      }
    }
  }

  outlinePoints.add(endPoint);

  return outlinePoints;
}

/// Translate and scale (Procrustes analysis). The scale comes from the first
/// and last translated points only, as in the original.
List<HwPoint> normalizeCurve(List<HwPoint> curve) {
  final outlinedCurve = outlineCurve(curve);
  final meanX = average([for (final p in outlinedCurve) p.x]);
  final meanY = average([for (final p in outlinedCurve) p.y]);
  final HwPoint mean = (x: meanX, y: meanY);
  final translatedCurve = [for (final p in outlinedCurve) subtract(p, mean)];
  final first = translatedCurve[0];
  final last = translatedCurve[translatedCurve.length - 1];
  final scale = math.sqrt(
    average([
      _pow2(first.x) + _pow2(first.y),
      _pow2(last.x) + _pow2(last.y),
    ]),
  );
  final scaledCurve = [
    for (final p in translatedCurve) (x: p.x / scale, y: p.y / scale),
  ];
  return subdivideCurve(scaledCurve);
}

/// Rotates around the origin.
List<HwPoint> rotate(List<HwPoint> curve, double theta) {
  return [
    for (final p in curve)
      (
        x: math.cos(theta) * p.x - math.sin(theta) * p.y,
        y: math.sin(theta) * p.x + math.cos(theta) * p.y,
      ),
  ];
}

/// `_filterParallelPoints`: removes intermediate points that lie on the same
/// line as their neighbours.
List<HwPoint> filterParallelPoints(List<HwPoint> points) {
  if (points.length < 3) return points;
  final filteredPoints = <HwPoint>[points[0], points[1]];
  for (var k = 2; k < points.length; k++) {
    final point = points[k];
    final n = filteredPoints.length;
    final curVect = subtract(point, filteredPoints[n - 1]);
    final prevVect = subtract(filteredPoints[n - 1], filteredPoints[n - 2]);
    // z of the cross product; 0 means parallel.
    final isParallel = curVect.y * prevVect.x - curVect.x * prevVect.y == 0;
    if (isParallel) {
      filteredPoints.removeLast();
    }
    filteredPoints.add(point);
  }
  return filteredPoints;
}

/// Moves the start point of [points] backwards by [dist] along the first
/// segment (after removing collinear intermediate points).
List<HwPoint> extendStart(List<HwPoint> points, double dist) {
  final filteredPoints = filterParallelPoints(points);
  if (filteredPoints.length < 2) return filteredPoints;
  final p1 = filteredPoints[1];
  final p2 = filteredPoints[0];
  final newStart = extendPointOnLine(p1, p2, dist);
  return [newStart, ...filteredPoints.sublist(1)];
}

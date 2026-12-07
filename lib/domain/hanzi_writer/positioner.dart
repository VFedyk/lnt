// Ported from Hanzi Writer 3.5.0 (https://github.com/chanind/hanzi-writer),
// Copyright (c) 2014 David Chanin, MIT License. See assets/hanzi/HANZI_WRITER_LICENSE.txt.
//
// src/Positioner.ts: maps between widget space (y down) and character space
// (y up, bounds (0, -124)–(1024, 900) for every makemeahanzi character).

import 'dart:math' as math;

import 'hw_point.dart';

const HwPoint _boundsFrom = (x: 0, y: -124);
const HwPoint _boundsTo = (x: 1024, y: 900);
final double _preScaledWidth = _boundsTo.x - _boundsFrom.x;
final double _preScaledHeight = _boundsTo.y - _boundsFrom.y;

class Positioner {
  final double width;
  final double height;
  final double padding;
  final double scale;
  final double xOffset;
  final double yOffset;

  Positioner._(
    this.width,
    this.height,
    this.padding,
    this.scale,
    this.xOffset,
    this.yOffset,
  );

  factory Positioner({
    required double width,
    required double height,
    required double padding,
  }) {
    final effectiveWidth = width - 2 * padding;
    final effectiveHeight = height - 2 * padding;
    final scaleX = effectiveWidth / _preScaledWidth;
    final scaleY = effectiveHeight / _preScaledHeight;

    final scale = math.min(scaleX, scaleY);

    final xCenteringBuffer =
        padding + (effectiveWidth - scale * _preScaledWidth) / 2;
    final yCenteringBuffer =
        padding + (effectiveHeight - scale * _preScaledHeight) / 2;

    final xOffset = -1 * _boundsFrom.x * scale + xCenteringBuffer;
    final yOffset = -1 * _boundsFrom.y * scale + yCenteringBuffer;
    return Positioner._(width, height, padding, scale, xOffset, yOffset);
  }

  /// Widget-space point → character space (`convertExternalPoint`).
  HwPoint toCharacterSpace(double x, double y) => (
        x: (x - xOffset) / scale,
        y: (height - yOffset - y) / scale,
      );

  /// Character-space point → widget space (inverse of [toCharacterSpace]).
  HwPoint toWidgetSpace(HwPoint p) => (
        x: p.x * scale + xOffset,
        y: height - yOffset - p.y * scale,
      );
}

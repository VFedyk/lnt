import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../domain/hanzi_writer/positioner.dart';
import 'stroke_quiz_animation.dart';

/// Colours of a stroke quiz, resolved from the theme.
@immutable
class StrokeQuizColors {
  final Color stroke;
  final Color outline;
  final Color highlight;
  final Color drawing;

  const StrokeQuizColors({
    required this.stroke,
    required this.outline,
    required this.highlight,
    required this.drawing,
  });

  @override
  bool operator ==(Object other) =>
      other is StrokeQuizColors &&
      other.stroke == stroke &&
      other.outline == outline &&
      other.highlight == highlight &&
      other.drawing == drawing;

  @override
  int get hashCode => Object.hash(stroke, outline, highlight, drawing);
}

/// Hanzi Writer's hint stroke width, in character units.
const double _hintStrokeWidth = 200;

/// Draws one frame of a stroke quiz.
///
/// [strokePaths] (outlines) and [hintPaths] (each stroke's median with its
/// start extended by half the hint width) are in character space and parsed
/// once per character by the widget, never here.
class StrokeQuizPainter extends CustomPainter {
  final String character;
  final List<Path> strokePaths;
  final List<Path> hintPaths;
  final StrokeQuizAnimation animation;
  final Positioner positioner;
  final StrokeQuizColors colors;
  final Duration Function() now;

  StrokeQuizPainter({
    required this.character,
    required this.strokePaths,
    required this.hintPaths,
    required this.animation,
    required this.positioner,
    required this.colors,
    required this.now,
    super.repaint,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final frame = animation.frameAt(now());
    final fill = Paint()..style = PaintingStyle.fill;

    canvas.save();
    canvas.translate(
      positioner.xOffset,
      positioner.height - positioner.yOffset,
    );
    canvas.scale(positioner.scale, -positioner.scale);

    // 1. Outline.
    fill.color = colors.outline;
    for (final p in strokePaths) {
      canvas.drawPath(p, fill);
    }

    // 2. Strokes drawn so far.
    for (var i = 0; i < strokePaths.length; i++) {
      final o = frame.mainOpacity[i];
      if (o <= 0) continue;
      fill.color = _fade(colors.stroke, o);
      canvas.drawPath(strokePaths[i], fill);
    }

    // 3. Hint: the stroke's median swept in, clipped to the stroke outline.
    final hint = frame.hintStroke;
    if (hint != null && frame.hintOpacity > 0 && frame.hintPortion > 0) {
      // PathMetrics can only be iterated once.
      final metrics = hintPaths[hint].computeMetrics().iterator;
      if (metrics.moveNext()) {
        final metric = metrics.current;
        canvas.save();
        canvas.clipPath(strokePaths[hint]);
        canvas.drawPath(
          metric.extractPath(0, metric.length * frame.hintPortion),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = _hintStrokeWidth
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.miter
            ..color = _fade(colors.highlight, frame.hintOpacity),
        );
        canvas.restore();
      }
    }

    // 4. Completion flash.
    if (frame.completeOpacity > 0) {
      fill.color = _fade(colors.highlight, frame.completeOpacity);
      for (final p in strokePaths) {
        canvas.drawPath(p, fill);
      }
    }

    canvas.restore();

    // 5. The user's pen strokes, in widget space.
    final pen = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(4, positioner.width / 70)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final s in frame.userStrokes) {
      if (s.opacity <= 0 || s.points.isEmpty) continue;
      pen.color = _fade(colors.drawing, s.opacity);
      final path = Path()..moveTo(s.points.first.dx, s.points.first.dy);
      for (final p in s.points.skip(1)) {
        path.lineTo(p.dx, p.dy);
      }
      if (s.points.length == 1) {
        canvas.drawCircle(
          s.points.first,
          pen.strokeWidth / 2,
          Paint()..color = pen.color,
        );
      } else {
        canvas.drawPath(path, pen);
      }
    }
  }

  static Color _fade(Color c, double opacity) =>
      c.withValues(alpha: c.a * opacity.clamp(0.0, 1.0));

  @override
  bool shouldRepaint(StrokeQuizPainter old) =>
      old.character != character ||
      !identical(old.strokePaths, strokePaths) ||
      !identical(old.animation, animation) ||
      old.positioner.width != positioner.width ||
      old.positioner.height != positioner.height ||
      old.colors != colors;
}

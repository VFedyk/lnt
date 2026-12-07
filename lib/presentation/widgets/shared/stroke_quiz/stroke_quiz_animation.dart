import 'dart:math' as math;
import 'dart:ui';

/// Hanzi Writer's easing (`Mutation.ts` `ease`). Flutter's
/// `Curves.easeInOutSine` is only a cubic approximation of it.
double hanziEase(double x) => -math.cos(x * math.pi) / 2 + 0.5;

/// One frame of the quiz's render state.
class StrokeQuizFrame {
  /// Per stroke, 0..1.
  final List<double> mainOpacity;
  final int? hintStroke;
  final double hintPortion;
  final double hintOpacity;

  /// Whole-character highlight on completion, 0..1.
  final double completeOpacity;
  final List<({List<Offset> points, double opacity})> userStrokes;

  const StrokeQuizFrame({
    required this.mainOpacity,
    this.hintStroke,
    this.hintPortion = 0,
    this.hintOpacity = 0,
    this.completeOpacity = 0,
    this.userStrokes = const [],
  });
}

class _UserStroke {
  final List<Offset> points;
  Duration? endedAt;
  _UserStroke(Offset start) : points = [start];
}

/// Time-based render model of a stroke quiz, with Hanzi Writer's timings.
///
/// Pure: every method takes the current time (from one monotonic clock) and
/// [frameAt] derives what to draw.
class StrokeQuizAnimation {
  /// `defaultOptions.strokeFadeDuration`.
  static const strokeFadeDuration = Duration(milliseconds: 400);

  /// `defaultOptions.drawingFadeDuration`.
  static const drawingFadeDuration = Duration(milliseconds: 300);

  /// `defaultOptions.strokeHighlightSpeed`.
  static const strokeHighlightSpeed = 2.0;

  /// Half of `strokeHighlightDuration * 2` (quizActions.highlightCompleteChar).
  static const completionFlashHalf = Duration(milliseconds: 200);

  /// The whole completion flash (in, then out).
  static const completionFlashDuration = Duration(milliseconds: 400);

  /// Length in ms of each of the hint's two phases
  /// (characterActions.highlightStroke).
  static double hintPhaseMs(double strokeLength) =>
      (strokeLength + 600) / (3 * strokeHighlightSpeed);

  final List<Duration?> _revealedAt;
  ({int stroke, Duration start, double phaseMs})? _hint;
  Duration? _flashAt;
  final Map<int, _UserStroke> _userStrokes = {};
  int _nextUserStrokeId = 0;

  StrokeQuizAnimation(int strokeCount)
      : _revealedAt = List<Duration?>.filled(strokeCount, null);

  /// Fades stroke [i] in on the main layer.
  void revealStroke(int i, Duration now) => _revealedAt[i] ??= now;

  /// Plays the hint for stroke [i], replacing any hint still running.
  void startHint(int i, double strokeLength, Duration now) {
    _hint = (stroke: i, start: now, phaseMs: hintPhaseMs(strokeLength));
  }

  /// Flashes the whole character. Like Hanzi Writer, which resets the whole
  /// highlight layer for it, this ends any running hint.
  void startCompletionFlash(Duration now) {
    _hint = null;
    _flashAt = now;
  }

  /// Starts a user stroke at [p] (widget space) and returns its id.
  int beginUserStroke(Offset p) {
    final id = _nextUserStrokeId++;
    _userStrokes[id] = _UserStroke(p);
    return id;
  }

  void extendUserStroke(int id, Offset p) => _userStrokes[id]?.points.add(p);

  /// Starts the stroke's fade-out; [frameAt] removes it once faded.
  void endUserStroke(int id, Duration now) =>
      _userStrokes[id]?.endedAt ??= now;

  StrokeQuizFrame frameAt(Duration now) {
    final mainOpacity = [
      for (final at in _revealedAt)
        at == null ? 0.0 : hanziEase(_progress(now, at, strokeFadeDuration)),
    ];

    int? hintStroke;
    var hintPortion = 0.0;
    var hintOpacity = 0.0;
    final hint = _hint;
    if (hint != null) {
      final t = _ms(now - hint.start);
      final d = hint.phaseMs;
      if (t < d) {
        hintStroke = hint.stroke;
        hintPortion = hintOpacity = hanziEase(math.max(0, t) / d);
      } else if (t < 2 * d) {
        hintStroke = hint.stroke;
        hintPortion = 1;
        hintOpacity = 1 - hanziEase((t - d) / d);
      } else {
        _hint = null;
      }
    }

    var completeOpacity = 0.0;
    final flashAt = _flashAt;
    if (flashAt != null) {
      final t = _ms(now - flashAt);
      final half = _ms(completionFlashHalf);
      if (t < half) {
        completeOpacity = hanziEase(math.max(0, t) / half);
      } else if (t < 2 * half) {
        completeOpacity = 1 - hanziEase((t - half) / half);
      } else {
        _flashAt = null;
      }
    }

    _userStrokes.removeWhere(
      (_, s) => s.endedAt != null && now - s.endedAt! >= drawingFadeDuration,
    );
    final userStrokes = [
      for (final s in _userStrokes.values)
        (
          points: s.points,
          opacity: s.endedAt == null
              ? 1.0
              : 1 - hanziEase(_progress(now, s.endedAt!, drawingFadeDuration)),
        ),
    ];

    return StrokeQuizFrame(
      mainOpacity: mainOpacity,
      hintStroke: hintStroke,
      hintPortion: hintPortion,
      hintOpacity: hintOpacity,
      completeOpacity: completeOpacity,
      userStrokes: userStrokes,
    );
  }

  /// Whether anything is still changing over time at [now]: a stroke fading
  /// in, a hint, the completion flash, or a finished user stroke fading out.
  bool isAnimating(Duration now) {
    for (final at in _revealedAt) {
      if (at != null && now - at < strokeFadeDuration) return true;
    }
    final hint = _hint;
    if (hint != null && _ms(now - hint.start) < 2 * hint.phaseMs) return true;
    final flashAt = _flashAt;
    if (flashAt != null && now - flashAt < completionFlashHalf * 2) return true;
    for (final s in _userStrokes.values) {
      if (s.endedAt != null && now - s.endedAt! < drawingFadeDuration) {
        return true;
      }
    }
    return false;
  }

  static double _ms(Duration d) => d.inMicroseconds / 1000;

  static double _progress(Duration now, Duration start, Duration length) =>
      (_ms(now - start) / _ms(length)).clamp(0.0, 1.0);
}

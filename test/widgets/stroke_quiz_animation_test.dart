import 'package:flutter_test/flutter_test.dart';
import 'package:language_nerd_tools/presentation/widgets/shared/stroke_quiz/stroke_quiz_animation.dart';

Duration ms(num v) => Duration(microseconds: (v * 1000).round());

void main() {
  test('hanziEase matches the Mutation.ts formula', () {
    expect(hanziEase(0), closeTo(0, 1e-12));
    expect(hanziEase(0.5), closeTo(0.5, 1e-12));
    expect(hanziEase(1), closeTo(1, 1e-12));
  });

  test('revealed strokes fade in over 400 ms', () {
    final a = StrokeQuizAnimation(2)..revealStroke(1, ms(1000));
    expect(a.frameAt(ms(1000)).mainOpacity, [0, 0]);
    expect(a.frameAt(ms(1200)).mainOpacity[1], closeTo(0.5, 1e-9));
    expect(a.frameAt(ms(1400)).mainOpacity, [0, 1]);
    expect(a.isAnimating(ms(1399)), isTrue);
    expect(a.isAnimating(ms(1400)), isFalse);
  });

  test('hint sweeps in, then fades out, each phase (len + 600) / 6 ms', () {
    // stroke length 600 → 200 ms per phase.
    final a = StrokeQuizAnimation(1)..startHint(0, 600, Duration.zero);
    final mid1 = a.frameAt(ms(100));
    expect(mid1.hintStroke, 0);
    expect(mid1.hintPortion, closeTo(0.5, 1e-9));
    expect(mid1.hintOpacity, closeTo(0.5, 1e-9));
    final mid2 = a.frameAt(ms(300));
    expect(mid2.hintPortion, 1);
    expect(mid2.hintOpacity, closeTo(0.5, 1e-9));
    expect(a.isAnimating(ms(399)), isTrue);
    expect(a.frameAt(ms(400)).hintStroke, isNull);
    expect(a.isAnimating(ms(400)), isFalse);
  });

  test('a new hint replaces the running one; the completion flash ends it', () {
    final a = StrokeQuizAnimation(2)
      ..startHint(0, 600, Duration.zero)
      ..startHint(1, 600, ms(50));
    expect(a.frameAt(ms(150)).hintStroke, 1);
    a.startCompletionFlash(ms(150));
    final f = a.frameAt(ms(250));
    expect(f.hintStroke, isNull);
    expect(f.completeOpacity, closeTo(0.5, 1e-9));
    expect(a.frameAt(ms(350)).completeOpacity, closeTo(1, 1e-9));
    expect(a.frameAt(ms(550)).completeOpacity, 0);
  });

  test('ended user strokes fade over 300 ms and are then pruned', () {
    final a = StrokeQuizAnimation(1);
    final id = a.beginUserStroke(Offset.zero);
    a.extendUserStroke(id, const Offset(10, 10));
    expect(a.isAnimating(ms(0)), isFalse, reason: 'active strokes are not timed');
    expect(a.frameAt(ms(0)).userStrokes.single.opacity, 1);
    a.endUserStroke(id, ms(100));
    expect(a.frameAt(ms(250)).userStrokes.single.opacity, closeTo(0.5, 1e-9));
    expect(a.isAnimating(ms(399)), isTrue);
    expect(a.frameAt(ms(400)).userStrokes, isEmpty);
    expect(a.isAnimating(ms(400)), isFalse);
  });
}

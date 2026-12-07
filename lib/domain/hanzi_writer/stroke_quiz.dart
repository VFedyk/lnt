// Ported from Hanzi Writer 3.5.0 (https://github.com/chanind/hanzi-writer),
// Copyright (c) 2014 David Chanin, MIT License. See assets/hanzi/HANZI_WRITER_LICENSE.txt.
//
// The quiz logic of src/Quiz.ts, without render state, timing or callbacks:
// the presentation layer turns each [StrokeQuizResult] into animations and
// events.

import 'character_stroke_data.dart';
import 'hw_point.dart';
import 'stroke_matcher.dart';

enum StrokeVerdict { ignored, correct, mistake }

class StrokeQuizResult {
  final StrokeVerdict verdict;

  /// The stroke that was being attempted (index before advancing).
  final int strokeNum;
  final int totalStrokes;
  final bool isBackwards;

  /// True when a mistake reaches `showHintAfterMisses` (and on every later
  /// miss on the same stroke).
  final bool showHint;

  /// True on the correct final stroke.
  final bool completed;
  final int totalMistakes;

  const StrokeQuizResult({
    required this.verdict,
    required this.strokeNum,
    required this.totalStrokes,
    this.isBackwards = false,
    this.showHint = false,
    this.completed = false,
    required this.totalMistakes,
  });
}

class StrokeQuiz {
  final CharacterStrokeData character;
  final double leniency;

  /// `null` disables hints (JS `false`).
  final int? showHintAfterMisses;
  final bool acceptBackwardsStrokes;

  /// `null` = off (JS `false`).
  final int? markStrokeCorrectAfterMisses;
  final bool isOutlineVisible;

  int _currentStrokeIndex = 0;
  int _mistakesOnStroke = 0;
  int _totalMistakes = 0;

  StrokeQuiz(
    this.character, {
    this.leniency = 1,
    this.showHintAfterMisses = 3,
    this.acceptBackwardsStrokes = false,
    this.markStrokeCorrectAfterMisses,
    this.isOutlineVisible = true,
  });

  int get currentStrokeIndex => _currentStrokeIndex;
  int get mistakesOnStroke => _mistakesOnStroke;
  int get totalMistakes => _totalMistakes;
  int get totalStrokes => character.strokes.length;
  bool get isComplete => _currentStrokeIndex >= character.strokes.length;

  /// Grades one user stroke. [rawPoints] are in character space, as captured
  /// (before de-duplication).
  StrokeQuizResult submitStroke(List<HwPoint> rawPoints) {
    final strokeNum = _currentStrokeIndex;
    // Single-point strokes are skipped, as in `Quiz.endUserStroke`. Two
    // identical points are not: they reach the matcher, de-duplicate to one
    // point and count as a mistake, as in JS.
    if (isComplete || rawPoints.length == 1) {
      return StrokeQuizResult(
        verdict: StrokeVerdict.ignored,
        strokeNum: strokeNum,
        totalStrokes: totalStrokes,
        totalMistakes: _totalMistakes,
      );
    }

    final match = strokeMatches(
      rawPoints,
      character,
      strokeNum,
      leniency: leniency,
      isOutlineVisible: isOutlineVisible,
    );

    final forceAccepted = markStrokeCorrectAfterMisses != null &&
        _mistakesOnStroke + 1 >= markStrokeCorrectAfterMisses!;

    final isAccepted = match.isMatch ||
        forceAccepted ||
        (match.isStrokeBackwards && acceptBackwardsStrokes);

    if (isAccepted) {
      _mistakesOnStroke = 0;
      _currentStrokeIndex += 1;
      return StrokeQuizResult(
        verdict: StrokeVerdict.correct,
        strokeNum: strokeNum,
        totalStrokes: totalStrokes,
        isBackwards: match.isStrokeBackwards,
        completed: _currentStrokeIndex == totalStrokes,
        totalMistakes: _totalMistakes,
      );
    }

    _mistakesOnStroke += 1;
    _totalMistakes += 1;
    return StrokeQuizResult(
      verdict: StrokeVerdict.mistake,
      strokeNum: strokeNum,
      totalStrokes: totalStrokes,
      isBackwards: match.isStrokeBackwards,
      showHint: showHintAfterMisses != null &&
          _mistakesOnStroke >= showHintAfterMisses!,
      totalMistakes: _totalMistakes,
    );
  }
}

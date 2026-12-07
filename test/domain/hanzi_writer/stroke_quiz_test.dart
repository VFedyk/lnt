import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:language_nerd_tools/domain/hanzi_writer/character_stroke_data.dart';
import 'package:language_nerd_tools/domain/hanzi_writer/hw_point.dart';
import 'package:language_nerd_tools/domain/hanzi_writer/stroke_quiz.dart';

void main() {
  late Map<String, dynamic> radicals;

  setUpAll(() {
    radicals = jsonDecode(File('assets/hanzi/radicals.json').readAsStringSync())
        as Map<String, dynamic>;
  });

  CharacterStrokeData char(String c) =>
      CharacterStrokeData.fromJson(c, radicals[c] as Map<String, dynamic>);

  // A stroke far from anything in 口: a mistake that is not a backwards match.
  const List<HwPoint> offCanvas = [(x: -900, y: -900), (x: -800, y: -800)];

  test('all medians in order: one correct per stroke, the last completes', () {
    final kou = char('口');
    final quiz = StrokeQuiz(kou);
    for (var i = 0; i < kou.strokes.length; i++) {
      final r = quiz.submitStroke(kou.strokes[i].points);
      expect(r.verdict, StrokeVerdict.correct, reason: 'stroke $i');
      expect(r.strokeNum, i);
      expect(r.totalStrokes, kou.strokes.length);
      expect(r.completed, i == kou.strokes.length - 1);
    }
    expect(quiz.isComplete, isTrue);
    expect(quiz.totalMistakes, 0);
  });

  test("口: stroke 1's median while stroke 0 is expected is a mistake", () {
    final kou = char('口');
    final quiz = StrokeQuiz(kou);
    final r = quiz.submitStroke(kou.strokes[1].points);
    expect(r.verdict, StrokeVerdict.mistake);
    expect(r.strokeNum, 0);
    expect(quiz.currentStrokeIndex, 0);
    expect(quiz.totalMistakes, 1);
  });

  test('hint shows from the third miss on and stays on', () {
    final quiz = StrokeQuiz(char('口'));
    final hints = [
      for (var i = 0; i < 4; i++) quiz.submitStroke(offCanvas).showHint,
    ];
    expect(hints, [false, false, true, true]);
    expect(quiz.mistakesOnStroke, 4);
    expect(quiz.totalMistakes, 4);
  });

  test('showHintAfterMisses: null never shows a hint', () {
    final quiz = StrokeQuiz(char('口'), showHintAfterMisses: null);
    for (var i = 0; i < 5; i++) {
      expect(quiz.submitStroke(offCanvas).showHint, isFalse);
    }
  });

  test('a reversed median is a backwards mistake, or correct if accepted', () {
    final yi = char('一');
    final reversed = yi.strokes[0].points.reversed.toList();

    final strict = StrokeQuiz(yi).submitStroke(reversed);
    expect(strict.verdict, StrokeVerdict.mistake);
    expect(strict.isBackwards, isTrue);

    final lenient = StrokeQuiz(yi, acceptBackwardsStrokes: true)
        .submitStroke(reversed);
    expect(lenient.verdict, StrokeVerdict.correct);
    expect(lenient.completed, isTrue);
  });

  test('a single point is ignored and changes nothing', () {
    final quiz = StrokeQuiz(char('口'));
    final r = quiz.submitStroke(const [(x: 300, y: 300)]);
    expect(r.verdict, StrokeVerdict.ignored);
    expect(quiz.currentStrokeIndex, 0);
    expect(quiz.mistakesOnStroke, 0);
    expect(quiz.totalMistakes, 0);
  });

  test('two identical points reach the matcher and count as a mistake', () {
    final quiz = StrokeQuiz(char('口'));
    final r = quiz.submitStroke(const [(x: 300, y: 300), (x: 300, y: 300)]);
    expect(r.verdict, StrokeVerdict.mistake);
    expect(quiz.totalMistakes, 1);
  });

  test('markStrokeCorrectAfterMisses: 2 accepts the second miss', () {
    final quiz = StrokeQuiz(char('口'), markStrokeCorrectAfterMisses: 2);
    expect(quiz.submitStroke(offCanvas).verdict, StrokeVerdict.mistake);
    final second = quiz.submitStroke(offCanvas);
    expect(second.verdict, StrokeVerdict.correct);
    expect(second.strokeNum, 0);
    expect(quiz.currentStrokeIndex, 1);
    expect(quiz.mistakesOnStroke, 0);
    expect(quiz.totalMistakes, 1);
  });

  test('submitting after completion is ignored', () {
    final yi = char('一');
    final quiz = StrokeQuiz(yi);
    expect(quiz.submitStroke(yi.strokes[0].points).completed, isTrue);
    final again = quiz.submitStroke(yi.strokes[0].points);
    expect(again.verdict, StrokeVerdict.ignored);
    expect(quiz.totalMistakes, 0);
  });
}

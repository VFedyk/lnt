import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:language_nerd_tools/data/services/stroke_data_service.dart';
import 'package:language_nerd_tools/domain/hanzi_writer/character_stroke_data.dart';
import 'package:language_nerd_tools/domain/hanzi_writer/hw_point.dart';
import 'package:language_nerd_tools/domain/hanzi_writer/positioner.dart';
import 'package:language_nerd_tools/l10n/app_localizations_setup.dart';
import 'package:language_nerd_tools/presentation/theme/app_theme.dart';
import 'package:language_nerd_tools/presentation/widgets/shared/stroke_quiz/stroke_quiz_events.dart';
import 'package:language_nerd_tools/presentation/widgets/shared/stroke_quiz/stroke_quiz_widget.dart';
import 'package:material_ui/material_ui.dart';

class _FakeStrokeData extends StrokeDataService {
  final Map<String, dynamic> radicals;
  bool fail;
  int calls = 0;

  _FakeStrokeData(this.radicals, {this.fail = false});

  @override
  Future<CharacterStrokeData> load(String character) async {
    calls++;
    if (fail) throw StrokeDataUnavailableException(character, 'offline');
    return CharacterStrokeData.fromJson(
      character,
      radicals[character] as Map<String, dynamic>,
    );
  }
}

void main() {
  late Map<String, dynamic> radicals;

  setUpAll(() {
    radicals = jsonDecode(File('assets/hanzi/radicals.json').readAsStringSync())
        as Map<String, dynamic>;
  });

  /// Pumps a quiz for [character] on a 400×400 surface and returns the
  /// events it emits.
  Future<List<StrokeQuizEvent>> pumpQuiz(
    WidgetTester tester,
    _FakeStrokeData service, {
    String character = '一',
  }) async {
    final events = <StrokeQuizEvent>[];
    final start = tester.binding.clock.now();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: appSupportedLocales,
        locale: const Locale('en'),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 400,
              height: 400,
              child: StrokeQuizWidget(
                character: character,
                onEvent: events.add,
                strokeDataService: service,
                clock: () => tester.binding.clock.now().difference(start),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump(); // let load() complete
    return events;
  }

  /// Drags along [points] (character space), mapped to the screen the way
  /// the widget maps them: side = 400 × 0.92, padding = side × 0.06.
  Future<void> draw(WidgetTester tester, List<HwPoint> points) async {
    final canvas = find.descendant(
      of: find.byType(StrokeQuizWidget),
      matching: find.byType(CustomPaint),
    );
    final origin = tester.getTopLeft(canvas);
    final side = tester.getSize(canvas).width;
    expect(side, closeTo(400 * 0.92, 1e-9));
    final pos = Positioner(width: side, height: side, padding: side * 0.06);
    Offset toScreen(HwPoint p) {
      final w = pos.toWidgetSpace(p);
      return origin + Offset(w.x, w.y);
    }

    final gesture = await tester.startGesture(toScreen(points.first));
    for (var i = 1; i < points.length; i++) {
      // Interpolate so the drag looks like a real finger.
      for (var k = 1; k <= 8; k++) {
        final a = points[i - 1], b = points[i];
        await gesture.moveTo(toScreen((
          x: a.x + (b.x - a.x) * k / 8,
          y: a.y + (b.y - a.y) * k / 8,
        )));
      }
    }
    await gesture.up();
    await tester.pump();
  }

  List<HwPoint> median(String c, int stroke) =>
      CharacterStrokeData.fromJson(c, radicals[c] as Map<String, dynamic>)
          .strokes[stroke]
          .points;

  testWidgets('drawing 一 correctly completes the quiz', (tester) async {
    final events = await pumpQuiz(tester, _FakeStrokeData(radicals));
    expect((events.single as StrokeQuizLoaded).totalStrokes, 1);
    await draw(tester, median('一', 0));

    expect(events, hasLength(3));
    final correct = events[1] as StrokeQuizCorrectStroke;
    expect(correct.strokeNum, 0);
    expect(correct.totalStrokes, 1);
    expect((events[2] as StrokeQuizComplete).totalMistakes, 0);

    // Further input is ignored once complete.
    await draw(tester, median('一', 0));
    expect(events, hasLength(3));
    await tester.pumpAndSettle();
  });

  testWidgets('drawing 一 right to left is a backwards mistake', (tester) async {
    final events = await pumpQuiz(tester, _FakeStrokeData(radicals));
    await draw(tester, median('一', 0).reversed.toList());

    final mistake = events.whereType<StrokeQuizMistake>().single;
    expect(mistake.strokeNum, 0);
    expect(mistake.isBackwards, isTrue);
    await tester.pumpAndSettle();
  });

  testWidgets('a short dab below the touch slop is graded as a mistake',
      (tester) async {
    final events = await pumpQuiz(tester, _FakeStrokeData(radicals));
    // ~16 character units ≈ 5 px on this surface.
    await draw(tester, const [(x: 500, y: 400), (x: 516, y: 400)]);
    expect(events.whereType<StrokeQuizMistake>(), hasLength(1));
    await tester.pumpAndSettle();
  });

  testWidgets('a tap is a single-point stroke and is ignored', (tester) async {
    final events = await pumpQuiz(tester, _FakeStrokeData(radicals));
    await tester.tapAt(tester.getCenter(find.byType(StrokeQuizWidget)));
    await tester.pumpAndSettle();
    expect(events, hasLength(1), reason: 'only the loaded event');

    await draw(tester, median('一', 0));
    expect(events.last, isA<StrokeQuizComplete>());
    await tester.pumpAndSettle();
  });

  testWidgets('changing the character without a new key starts a new quiz',
      (tester) async {
    final service = _FakeStrokeData(radicals);
    await pumpQuiz(tester, service);
    await draw(tester, median('一', 0).reversed.toList()); // one mistake

    final events = await pumpQuiz(tester, service, character: '口');
    expect(service.calls, 2);
    expect((events.single as StrokeQuizLoaded).totalStrokes, 3);

    await draw(tester, median('口', 0));
    final correct = events.whereType<StrokeQuizCorrectStroke>().single;
    expect(correct.strokeNum, 0);
    expect(correct.totalStrokes, 3);
    await tester.pumpAndSettle();
  });

  testWidgets('a load error shows the placeholder and Retry reloads',
      (tester) async {
    final service = _FakeStrokeData(radicals, fail: true);
    final events = await pumpQuiz(tester, service);

    expect(find.text("Couldn't load stroke data for this character."),
        findsOneWidget);
    expect(events.single, isA<StrokeQuizLoadError>());
    expect(service.calls, 1);

    service.fail = false;
    await tester.tap(find.text('Retry'));
    await tester.pump();
    await tester.pump();
    expect(service.calls, 2);
    expect(find.text('Retry'), findsNothing);
    expect(
      find.descendant(
        of: find.byType(StrokeQuizWidget),
        matching: find.byType(CustomPaint),
      ),
      findsOneWidget,
    );
    expect(events, hasLength(2), reason: 'no second error event');
    expect((events.last as StrokeQuizLoaded).totalStrokes, 1);
  });

  testWidgets('animations finish and the ticker stops (hint + completion)',
      (tester) async {
    final events = await pumpQuiz(tester, _FakeStrokeData(radicals),
        character: '口');
    // Three misses trigger the hint animation.
    const List<HwPoint> wrong = [(x: 900, y: 850), (x: 950, y: 800)];
    for (var i = 0; i < 3; i++) {
      await draw(tester, wrong);
    }
    expect(events.whereType<StrokeQuizMistake>(), hasLength(3));
    expect(tester.binding.hasScheduledFrame, isTrue, reason: 'hint is playing');
    await tester.pumpAndSettle();
    expect(tester.binding.hasScheduledFrame, isFalse);

    for (var s = 0; s < 3; s++) {
      await draw(tester, median('口', s));
    }
    expect(events.last, isA<StrokeQuizComplete>());
    await tester.pumpAndSettle();
    expect(tester.binding.hasScheduledFrame, isFalse);
  });
}

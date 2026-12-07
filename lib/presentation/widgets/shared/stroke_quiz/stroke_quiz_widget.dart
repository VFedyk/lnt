import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/services/stroke_data_service.dart';
import '../../../../domain/hanzi_writer/character_stroke_data.dart';
import '../../../../domain/hanzi_writer/geometry.dart';
import '../../../../domain/hanzi_writer/hw_point.dart';
import '../../../../domain/hanzi_writer/positioner.dart';
import '../../../../domain/hanzi_writer/stroke_quiz.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../service_locator.dart';
import '../../../../utils/constants.dart';
import '../../../theme/app_theme.dart';
import 'stroke_quiz_animation.dart';
import 'stroke_quiz_events.dart';
import 'stroke_quiz_painter.dart';
import 'svg_path_parser.dart';

/// A Hanzi Writer–style writing quiz for [character], drawn in pure Flutter.
///
/// Stroke data comes from [StrokeDataService] (bundled for the 214 radicals,
/// so it works offline). Strokes are graded by a Dart port of Hanzi Writer
/// 3.5.0's matcher. Reset the quiz by giving the widget a new key.
class StrokeQuizWidget extends StatefulWidget {
  final String character;
  final void Function(StrokeQuizEvent event)? onEvent;
  final double leniency;

  /// `null` disables hints.
  final int? showHintAfterMisses;

  /// Defaults to the `strokeData` service-locator getter.
  final StrokeDataService? strokeDataService;

  /// Replaces the internal [Stopwatch] as the animation clock. Widget tests
  /// pass one that follows fake time, which a [Stopwatch] does not.
  @visibleForTesting
  final Duration Function()? clock;

  const StrokeQuizWidget({
    super.key,
    required this.character,
    this.onEvent,
    this.leniency = 1,
    this.showHintAfterMisses = 3,
    this.strokeDataService,
    this.clock,
  });

  @override
  State<StrokeQuizWidget> createState() => _StrokeQuizWidgetState();
}

enum _Phase { loading, error, ready }

/// Hint polyline start extension: half of Hanzi Writer's 200-unit stroke.
const double _hintStartExtension = 100;

class _StrokeQuizWidgetState extends State<StrokeQuizWidget>
    with SingleTickerProviderStateMixin {
  // The only clock. Ticker.elapsed resets whenever the ticker restarts, so it
  // only drives repaints.
  final Stopwatch _clock = Stopwatch()..start();
  late final Ticker _ticker = createTicker(_onTick);
  final ValueNotifier<int> _repaint = ValueNotifier(0);

  _Phase _phase = _Phase.loading;
  int _loadGeneration = 0;

  CharacterStrokeData? _data;
  StrokeQuiz? _quiz;
  StrokeQuizAnimation? _animation;
  List<Path> _strokePaths = const [];
  List<Path> _hintPaths = const [];
  Positioner? _positioner;

  int? _activeStroke;
  int? _activePointer;
  final List<HwPoint> _activePoints = [];

  Duration get _now => widget.clock?.call() ?? _clock.elapsed;

  @override
  void initState() {
    super.initState();
    _load();
  }

  /// A new character (or data source) starts a fresh quiz, as a new key
  /// would. `leniency` and `showHintAfterMisses` are read when the quiz is
  /// built, so changing only those takes effect on the next character.
  @override
  void didUpdateWidget(StrokeQuizWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.character == widget.character &&
        oldWidget.strokeDataService == widget.strokeDataService) {
      return;
    }
    _data = null;
    _quiz = null;
    _animation = null;
    _strokePaths = const [];
    _hintPaths = const [];
    _activeStroke = null;
    _activePointer = null;
    _activePoints.clear();
    _phase = _Phase.loading; // build() follows; no setState needed.
    _load();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _repaint.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final generation = ++_loadGeneration;
    if (_phase != _Phase.loading) setState(() => _phase = _Phase.loading);
    final service = widget.strokeDataService ?? strokeData;
    try {
      final data = await service.load(widget.character);
      final strokePaths = [
        for (final s in data.strokes) parseHanziSvgPath(s.path),
      ];
      final hintPaths = [
        for (final s in data.strokes)
          _polyline(extendStart(s.points, _hintStartExtension)),
      ];
      if (!mounted || generation != _loadGeneration) return;
      setState(() {
        _data = data;
        _quiz = StrokeQuiz(
          data,
          leniency: widget.leniency,
          showHintAfterMisses: widget.showHintAfterMisses,
          isOutlineVisible: true,
        );
        _animation = StrokeQuizAnimation(data.strokes.length);
        _strokePaths = strokePaths;
        _hintPaths = hintPaths;
        _phase = _Phase.ready;
      });
      widget.onEvent?.call(StrokeQuizLoaded(data.strokes.length));
    } catch (e) {
      if (!mounted || generation != _loadGeneration) return;
      setState(() => _phase = _Phase.error);
      widget.onEvent?.call(StrokeQuizLoadError(e));
    }
  }

  static Path _polyline(List<HwPoint> points) {
    final path = Path();
    if (points.isEmpty) return path;
    path.moveTo(points.first.x, points.first.y);
    for (final p in points.skip(1)) {
      path.lineTo(p.x, p.y);
    }
    return path;
  }

  void _onTick(Duration _) {
    _repaint.value++;
    final animation = _animation;
    if (_activeStroke == null &&
        (animation == null || !animation.isAnimating(_now))) {
      _ticker.stop();
    }
  }

  void _ensureTicking() {
    if (!_ticker.isActive) _ticker.start();
  }

  bool get _acceptsInput =>
      _phase == _Phase.ready && _quiz != null && !_quiz!.isComplete;

  // Raw pointer events rather than a pan recognizer: a pan only starts after
  // the touch slop (~18 px), which would silently drop short strokes that
  // Hanzi Writer grades. Like Hanzi Writer, a tap is a single-point stroke,
  // which the quiz ignores. Only one pointer draws at a time.

  void _onPointerDown(PointerDownEvent e) {
    final positioner = _positioner;
    if (_activePointer != null || !_acceptsInput || positioner == null) return;
    if (e.kind == PointerDeviceKind.mouse && e.buttons != kPrimaryMouseButton) {
      return;
    }
    final p = e.localPosition;
    _activePointer = e.pointer;
    _activeStroke = _animation!.beginUserStroke(p);
    _activePoints
      ..clear()
      ..add(positioner.toCharacterSpace(p.dx, p.dy));
    _repaint.value++;
  }

  void _onPointerMove(PointerMoveEvent e) {
    final id = _activeStroke;
    final positioner = _positioner;
    if (e.pointer != _activePointer || id == null || positioner == null) {
      return;
    }
    final p = e.localPosition;
    _animation!.extendUserStroke(id, p);
    _activePoints.add(positioner.toCharacterSpace(p.dx, p.dy));
    _repaint.value++;
  }

  /// The system took the pointer away: fade the stroke without grading it.
  void _onPointerCancel(PointerCancelEvent e) {
    final id = _activeStroke;
    if (e.pointer != _activePointer || id == null) return;
    _activePointer = null;
    _activeStroke = null;
    _activePoints.clear();
    _animation!.endUserStroke(id, _now);
    _ensureTicking();
  }

  void _onPointerUp(PointerUpEvent e) {
    final id = _activeStroke;
    if (e.pointer != _activePointer || id == null) return;
    _activePointer = null;
    _activeStroke = null;
    final now = _now;
    final animation = _animation!;
    final quiz = _quiz!;
    animation.endUserStroke(id, now);

    final result = quiz.submitStroke(List.of(_activePoints));
    _activePoints.clear();

    switch (result.verdict) {
      case StrokeVerdict.correct:
        animation.revealStroke(result.strokeNum, now);
        if (result.completed) animation.startCompletionFlash(now);
        widget.onEvent?.call(
          StrokeQuizCorrectStroke(result.strokeNum, result.totalStrokes),
        );
        if (result.completed) {
          widget.onEvent?.call(StrokeQuizComplete(result.totalMistakes));
        }
      case StrokeVerdict.mistake:
        if (result.showHint) {
          final i = quiz.currentStrokeIndex;
          animation.startHint(i, _data!.strokes[i].length, now);
        }
        widget.onEvent?.call(
          StrokeQuizMistake(result.strokeNum, isBackwards: result.isBackwards),
        );
      case StrokeVerdict.ignored:
        break;
    }
    _ensureTicking();
  }

  @override
  Widget build(BuildContext context) {
    switch (_phase) {
      case _Phase.loading:
        return const Center(child: CircularProgressIndicator());
      case _Phase.error:
        return _ErrorPlaceholder(onRetry: _load);
      case _Phase.ready:
        break;
    }

    final scheme = Theme.of(context).colorScheme;
    final colors = StrokeQuizColors(
      stroke: scheme.onSurface,
      outline: scheme.outlineVariant,
      highlight: context.appColors.success,
      drawing: scheme.primary,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final side = _side(constraints);
        var positioner = _positioner;
        if (positioner == null || positioner.width != side) {
          positioner = _positioner =
              Positioner(width: side, height: side, padding: side * 0.06);
        }
        return Center(
          child: SizedBox.square(
            dimension: side,
            child: Listener(
              behavior: HitTestBehavior.opaque,
              onPointerDown: _onPointerDown,
              onPointerMove: _onPointerMove,
              onPointerUp: _onPointerUp,
              onPointerCancel: _onPointerCancel,
              child: CustomPaint(
                size: Size.square(side),
                painter: StrokeQuizPainter(
                  character: widget.character,
                  strokePaths: _strokePaths,
                  hintPaths: _hintPaths,
                  animation: _animation!,
                  positioner: positioner,
                  colors: colors,
                  now: () => _now,
                  repaint: _repaint,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  static double _side(BoxConstraints c) {
    final w = c.maxWidth.isFinite ? c.maxWidth : null;
    final h = c.maxHeight.isFinite ? c.maxHeight : null;
    final shortest = (w != null && h != null)
        ? math.min(w, h)
        : (w ?? h ?? 300);
    return shortest * 0.92;
  }
}

class _ErrorPlaceholder extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorPlaceholder({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = Theme.of(context).colorScheme.onSurfaceVariant;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingXL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_outlined, size: 48, color: color),
            const SizedBox(height: AppConstants.spacingM),
            Text(
              l10n.strokeDataLoadFailed,
              textAlign: TextAlign.center,
              style: TextStyle(color: color),
            ),
            const SizedBox(height: AppConstants.spacingL),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text(l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}

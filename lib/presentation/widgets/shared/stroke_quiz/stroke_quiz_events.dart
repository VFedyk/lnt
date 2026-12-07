/// Events surfaced by [StrokeQuizWidget].
sealed class StrokeQuizEvent {}

/// Stroke data is loaded and the quiz is ready for input. Emitted once per
/// character (again after a successful Retry or a character change).
final class StrokeQuizLoaded extends StrokeQuizEvent {
  final int totalStrokes;
  StrokeQuizLoaded(this.totalStrokes);

  @override
  String toString() => 'StrokeQuizLoaded($totalStrokes)';
}

/// Stroke [strokeNum] (0-based) was accepted.
final class StrokeQuizCorrectStroke extends StrokeQuizEvent {
  final int strokeNum;
  final int totalStrokes;
  StrokeQuizCorrectStroke(this.strokeNum, this.totalStrokes);

  @override
  String toString() => 'StrokeQuizCorrectStroke($strokeNum, $totalStrokes)';
}

/// A stroke drawn while [strokeNum] was expected was rejected.
/// [isBackwards] is true when it would have matched drawn the other way.
final class StrokeQuizMistake extends StrokeQuizEvent {
  final int strokeNum;
  final bool isBackwards;
  StrokeQuizMistake(this.strokeNum, {this.isBackwards = false});

  @override
  String toString() =>
      'StrokeQuizMistake($strokeNum, isBackwards: $isBackwards)';
}

/// The last stroke was accepted.
final class StrokeQuizComplete extends StrokeQuizEvent {
  final int totalMistakes;
  StrokeQuizComplete(this.totalMistakes);

  @override
  String toString() => 'StrokeQuizComplete($totalMistakes)';
}

/// The character's stroke data could not be loaded.
final class StrokeQuizLoadError extends StrokeQuizEvent {
  final Object error;
  StrokeQuizLoadError(this.error);

  @override
  String toString() => 'StrokeQuizLoadError($error)';
}

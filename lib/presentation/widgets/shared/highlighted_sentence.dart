import 'package:material_ui/material_ui.dart';

import '../../../domain/entities/language.dart';
import '../../../services/text_parser_service.dart';
import '../../theme/term_status_ui.dart';

/// Renders [sentence] with every case-insensitive, word-boundary occurrence of
/// [termText] bolded in the term's status colour. Falls back to plain text when the term
/// isn't found in the sentence.
///
/// Shared by the flashcard and cloze review screens and the term-edit
/// Sentences tab.
class HighlightedSentence extends StatelessWidget {
  final String sentence;
  final String termText;
  final int status;
  final double? fontSize;
  final TextAlign textAlign;
  final int? maxLines;
  final bool italic;

  /// When supplied, the term is located with the language's word pattern
  /// instead of a bare substring search, so `on` cannot match inside `London`.
  final Language? language;

  const HighlightedSentence({
    super.key,
    required this.sentence,
    required this.termText,
    required this.status,
    this.fontSize,
    this.textAlign = TextAlign.center,
    this.maxLines = 3,
    this.italic = true,
    this.language,
  });

  @override
  Widget build(BuildContext context) {
    final baseStyle = TextStyle(
      fontSize: fontSize,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
      fontStyle: italic ? FontStyle.italic : FontStyle.normal,
    );

    final ranges = TextParserService.findAllOccurrences(
      sentence,
      termText.toLowerCase(),
      language: language,
    );

    if (ranges.isEmpty) {
      return Text(
        sentence,
        style: baseStyle,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: maxLines != null ? TextOverflow.ellipsis : TextOverflow.clip,
      );
    }

    final highlight = TextStyle(
      fontWeight: FontWeight.bold,
      color: TermStatusUI.colorFor(status),
      fontStyle: FontStyle.normal,
    );
    final spans = <TextSpan>[];
    var cursor = 0;
    for (final r in ranges) {
      if (r.start > cursor) {
        spans.add(TextSpan(text: sentence.substring(cursor, r.start)));
      }
      spans.add(
        TextSpan(text: sentence.substring(r.start, r.end), style: highlight),
      );
      cursor = r.end;
    }
    if (cursor < sentence.length) {
      spans.add(TextSpan(text: sentence.substring(cursor)));
    }

    return Text.rich(
      TextSpan(style: baseStyle, children: spans),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : TextOverflow.clip,
    );
  }
}

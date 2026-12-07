import 'dart:ui';

// Any letter is tokenised so unsupported commands are reported rather than
// skipped. A number's exponent `e` is consumed by the number alternative.
final _token = RegExp(r'[A-Za-z]|-?\d*\.?\d+(?:[eE][-+]?\d+)?');

/// Parses the absolute `M`/`L`/`Q`/`C`/`Z` subset of SVG path syntax that
/// hanzi-writer-data uses into a [Path] (coordinates unchanged).
///
/// Throws [FormatException] on any other command (including relative,
/// lower-case ones) or on a malformed argument list.
Path parseHanziSvgPath(String d) {
  final tokens = [for (final m in _token.allMatches(d)) m[0]!];
  final path = Path();
  var i = 0;
  String? command;

  double next() {
    if (i >= tokens.length) {
      throw FormatException('SVG path ends inside command $command', d);
    }
    final v = double.tryParse(tokens[i]);
    if (v == null) {
      throw FormatException('Expected a number after $command', d);
    }
    i++;
    return v;
  }

  while (i < tokens.length) {
    final t = tokens[i];
    final isCommand = double.tryParse(t) == null;
    if (isCommand) {
      command = t;
      i++;
    } else if (command == null || command == 'Z') {
      throw FormatException('SVG path has a number without a command', d);
    }
    // A number right after an argument list repeats the last command, with
    // `M` continuing as `L`, as SVG specifies.
    switch (command) {
      case 'M':
        path.moveTo(next(), next());
        command = 'L';
      case 'L':
        path.lineTo(next(), next());
      case 'Q':
        path.quadraticBezierTo(next(), next(), next(), next());
      case 'C':
        path.cubicTo(next(), next(), next(), next(), next(), next());
      case 'Z':
        path.close();
      default:
        throw FormatException('Unsupported SVG path command "$command"', d);
    }
  }
  return path;
}

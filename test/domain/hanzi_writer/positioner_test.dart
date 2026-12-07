import 'package:flutter_test/flutter_test.dart';
import 'package:language_nerd_tools/domain/hanzi_writer/positioner.dart';

void main() {
  for (final (w, h) in [(400.0, 400.0), (300.0, 500.0), (640.0, 360.0)]) {
    test('toWidgetSpace inverts toCharacterSpace (${w}x$h)', () {
      final pos = Positioner(width: w, height: h, padding: 24);
      for (var x = 0.0; x <= w; x += w / 7) {
        for (var y = 0.0; y <= h; y += h / 7) {
          final back = pos.toWidgetSpace(pos.toCharacterSpace(x, y));
          expect(back.x, closeTo(x, 1e-9));
          expect(back.y, closeTo(y, 1e-9));
        }
      }
    });
  }

  test('character corner (0, 900) maps to the top-left of the padded box', () {
    final pos = Positioner(width: 400, height: 400, padding: 24);
    final p = pos.toWidgetSpace((x: 0, y: 900));
    expect(p.x, closeTo(24, 1e-9));
    expect(p.y, closeTo(24, 1e-9));
    final q = pos.toWidgetSpace((x: 1024, y: -124));
    expect(q.x, closeTo(376, 1e-9));
    expect(q.y, closeTo(376, 1e-9));
  });

  test('a non-square box centres the character on the long axis', () {
    final pos = Positioner(width: 600, height: 400, padding: 0);
    expect(pos.scale, closeTo(400 / 1024, 1e-12));
    expect(pos.toWidgetSpace((x: 0, y: 900)).x, closeTo(100, 1e-9));
  });
}

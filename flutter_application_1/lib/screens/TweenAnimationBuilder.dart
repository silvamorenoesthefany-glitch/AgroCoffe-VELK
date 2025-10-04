// lib/widgets/futurista_background.dart
import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

class FuturistaBackground extends StatefulWidget {
  const FuturistaBackground({super.key, required this.child});
  final Widget child;

  @override
  State<FuturistaBackground> createState() => _FuturistaBackgroundState();
}

class _FuturistaBackgroundState extends State<FuturistaBackground> {
  final List<List<Color>> _gradients = [
    [
      Color(0xFF1B1B1B),
      Color(0xFF3E2723),
      Color(0xFF6D4C41),
    ], // café oscuro elegante
    [
      Color(0xFF121212),
      Color(0xFF2E1B0E),
      Color(0xFF5D4037),
    ], // tonos tierra profundos
    [
      Color(0xFF0D0D0D),
      Color(0xFF263238),
      Color(0xFF4E342E),
    ], // gris + café humo
    [Color(0xFF212121), Color(0xFF3E2723), Color(0xFF795548)], // madera oscura
    [
      Color(0xFF101010),
      Color(0xFF1B1B1B),
      Color(0xFF4E342E),
    ], // super profundo minimalista
    [
      Color(0xFF2C2C2C),
      Color(0xFF4E342E),
      Color(0xFF8D6E63),
    ], // café cálido sin saturar
    [
      Color(0xFF121212),
      Color(0xFF263238),
      Color(0xFF6D4C41),
    ], // humo + café intenso
    [
      Color(0xFF1A1A1A),
      Color(0xFF2E1B0E),
      Color(0xFF5D4037),
    ], // tierra + madera oscura
    [
      Color(0xFF000000),
      Color(0xFF212121),
      Color(0xFF4E342E),
    ], // negro elegante con café
    [Color(0xFF1B1B1B), Color(0xFF2E1B0E), Color(0xFF795548)], // café chocolate
  ];

  int _index = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    // cada 6s cambia al siguiente gradiente (coincide con la duración de la animación)
    _timer = Timer.periodic(const Duration(seconds: 6), (_) {
      setState(() => _index = (_index + 1) % _gradients.length);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nextIndex = (_index + 1) % _gradients.length;

    final beginGradient = LinearGradient(
      colors: _gradients[_index],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    final endGradient = LinearGradient(
      colors: _gradients[nextIndex],
      begin: Alignment.bottomRight,
      end: Alignment.topLeft,
    );

    return TweenAnimationBuilder<LinearGradient>(
      tween: GradientTween(begin: beginGradient, end: endGradient),
      duration: const Duration(seconds: 6),
      builder: (context, gradient, child) {
        return Container(
          decoration: BoxDecoration(gradient: gradient),
          child: widget.child,
        );
      },
    );
  }
}

/// Tween personalizado, seguro contra longitudes distintas y usando AlignmentGeometry.lerp
class GradientTween extends Tween<LinearGradient> {
  GradientTween({LinearGradient? begin, LinearGradient? end})
    : super(begin: begin, end: end);

  @override
  LinearGradient lerp(double t) {
    final LinearGradient a = begin ?? end!;
    final LinearGradient b = end ?? begin!;

    // Número de colores a generar (el máximo entre ambos)
    final int maxLen = math.max(a.colors.length, b.colors.length);

    // Interpolar colores; si una lista es más corta, usamos su último color como relleno.
    final List<Color> colors = List<Color>.generate(maxLen, (i) {
      final Color ca = i < a.colors.length ? a.colors[i] : a.colors.last;
      final Color cb = i < b.colors.length ? b.colors[i] : b.colors.last;
      return Color.lerp(ca, cb, t) ?? ca;
    });

    // Interpolamos stops de forma segura
    final List<double>? stops = _lerpStops(a.stops, b.stops, colors.length, t);

    // Interpolar begin/end con AlignmentGeometry.lerp (correcto para Alignment y AlignmentDirectional)
    final AlignmentGeometry beginAlign =
        AlignmentGeometry.lerp(a.begin, b.begin, t) ?? a.begin;
    final AlignmentGeometry endAlign =
        AlignmentGeometry.lerp(a.end, b.end, t) ?? a.end;

    // Mantener tileMode de manera simple (puedes customizar si quieres)
    final TileMode tile = t < 0.5 ? a.tileMode : b.tileMode;

    return LinearGradient(
      colors: colors,
      stops: stops,
      begin: beginAlign,
      end: endAlign,
      tileMode: tile,
      transform: _lerpTransform(a.transform, b.transform, t),
    );
  }

  /// Interpola la lista de stops; si ambas son null, genera stops equiespaciados.
  List<double>? _lerpStops(
    List<double>? a,
    List<double>? b,
    int len,
    double t,
  ) {
    if (len <= 1) return [0.0];

    List<double> genEven(int n) => List<double>.generate(n, (i) => i / (n - 1));

    final List<double> sa = a ?? genEven(len);
    final List<double> sb = b ?? genEven(len);

    final int maxLen = math.max(sa.length, sb.length);
    final List<double> sa2 = List<double>.generate(
      maxLen,
      (i) => i < sa.length ? sa[i] : sa.last,
    );
    final List<double> sb2 = List<double>.generate(
      maxLen,
      (i) => i < sb.length ? sb[i] : sb.last,
    );

    return List<double>.generate(maxLen, (i) => sa2[i] * (1 - t) + sb2[i] * t);
  }

  /// Si hay transform, interpola; si no, devuelve null
  GradientTransform? _lerpTransform(
    GradientTransform? a,
    GradientTransform? b,
    double t,
  ) {
    // No es trivial interpolar transform complejas; lo dejamos por ahora: prioriza b cuando t>0.5
    return t < 0.5 ? a : b;
  }
}

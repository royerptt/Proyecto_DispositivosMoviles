import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Dibuja un texto centrado verticalmente en [pos].
void _texto(
  Canvas canvas,
  String t,
  Offset pos, {
  double size = 10,
  Color color = Colors.black54,
  bool negrita = false,
  TextAlign align = TextAlign.center,
}) {
  final tp = TextPainter(
    text: TextSpan(
      text: t,
      style: TextStyle(
        fontSize: size,
        color: color,
        fontWeight: negrita ? FontWeight.bold : FontWeight.normal,
      ),
    ),
    textDirection: TextDirection.ltr,
  )..layout();
  double dx = pos.dx;
  if (align == TextAlign.center) dx -= tp.width / 2;
  if (align == TextAlign.right) dx -= tp.width;
  tp.paint(canvas, Offset(dx, pos.dy - tp.height / 2));
}

/// Gráfico de línea con área (citas por semana / por día).
class GraficoLineas extends CustomPainter {
  final List<int> valores;
  final List<String> etiquetas;
  final Color color;
  GraficoLineas(this.valores, this.etiquetas, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    const izq = 30.0, der = 14.0, arriba = 22.0, abajo = 24.0;
    final w = size.width - izq - der;
    final h = size.height - arriba - abajo;

    final maxV = valores.isEmpty ? 0 : valores.reduce((a, b) => math.max(a, b));
    final tope = math.max(4, (maxV / 4).ceil() * 4);

    // Cuadrícula y eje Y
    final grid = Paint()
      ..color = const Color(0xFFE8D5CC)
      ..strokeWidth = 1;
    for (int i = 0; i <= 4; i++) {
      final y = arriba + h - h * i / 4;
      canvas.drawLine(Offset(izq, y), Offset(izq + w, y), grid);
      _texto(
        canvas,
        '${(tope * i / 4).round()}',
        Offset(izq - 6, y),
        align: TextAlign.right,
      );
    }
    if (valores.isEmpty) return;

    final n = valores.length;
    final dx = n == 1 ? 0.0 : w / (n - 1);
    final pts = [
      for (int i = 0; i < n; i++)
        Offset(
          izq + (n == 1 ? w / 2 : dx * i),
          arriba + h - h * valores[i] / tope,
        ),
    ];

    // Área bajo la línea
    final area = Path()..moveTo(pts.first.dx, arriba + h);
    for (final p in pts) {
      area.lineTo(p.dx, p.dy);
    }
    area.lineTo(pts.last.dx, arriba + h);
    area.close();
    canvas.drawPath(area, Paint()..color = color.withAlpha(50));

    // Línea
    final linea = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final p in pts.skip(1)) {
      linea.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      linea,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeJoin = StrokeJoin.round,
    );

    // Puntos, valores y etiquetas del eje X
    for (int i = 0; i < n; i++) {
      canvas.drawCircle(pts[i], 5, Paint()..color = Colors.white);
      canvas.drawCircle(
        pts[i],
        5,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
      _texto(
        canvas,
        '${valores[i]}',
        Offset(pts[i].dx, pts[i].dy - 13),
        size: 11,
        color: color,
        negrita: true,
      );
      _texto(
        canvas,
        etiquetas[i],
        Offset(pts[i].dx, arriba + h + 13),
        size: 10.5,
      );
    }
  }

  @override
  bool shouldRepaint(covariant GraficoLineas old) => true;
}

/// Gráfico de dona (servicios por categoría).
class GraficoDona extends CustomPainter {
  final List<double> valores;
  final List<Color> colores;
  final String centro;
  final String sub;
  GraficoDona(this.valores, this.colores, this.centro, this.sub);

  @override
  void paint(Canvas canvas, Size size) {
    final lado = math.min(size.width, size.height);
    final grosor = lado * 0.22;
    final c = size.center(Offset.zero);
    final rect = Rect.fromCircle(center: c, radius: lado / 2 - grosor / 2);
    final total = valores.fold<double>(0, (a, b) => a + b);

    final pincel = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = grosor;

    if (total == 0) {
      canvas.drawArc(
        rect,
        0,
        2 * math.pi,
        false,
        pincel..color = const Color(0xFFE8D5CC),
      );
    } else {
      var inicio = -math.pi / 2;
      for (int i = 0; i < valores.length; i++) {
        final barrido = valores[i] / total * 2 * math.pi;
        final dibujar = barrido > 0.04
            ? barrido - 0.03
            : barrido; // pequeño espacio entre trozos
        canvas.drawArc(
          rect,
          inicio,
          dibujar,
          false,
          pincel..color = colores[i % colores.length],
        );
        inicio += barrido;
      }
    }

    _texto(
      canvas,
      centro,
      c.translate(0, -7),
      size: 24,
      color: const Color(0xFF8E1B3E),
      negrita: true,
    );
    _texto(canvas, sub, c.translate(0, 14), size: 11);
  }

  @override
  bool shouldRepaint(covariant GraficoDona old) => true;
}

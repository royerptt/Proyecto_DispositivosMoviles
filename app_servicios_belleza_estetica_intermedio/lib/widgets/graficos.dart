import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class GraficoLineas extends StatelessWidget {
  final List<int> valores;
  final List<String> etiquetas;
  final Color color;

  const GraficoLineas(this.valores, this.etiquetas, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    final maxValor = valores.isEmpty
        ? 0
        : valores.reduce((maximo, valor) => maximo > valor ? maximo : valor);
    final tope = math.max(4, ((maxValor / 4).ceil()) * 4);
    final intervaloY = tope / 4;
    final maxX = math.max(1, valores.length - 1).toDouble();
    final spots = [
      for (int i = 0; i < valores.length; i++)
        FlSpot(i.toDouble(), valores[i].toDouble()),
    ];

    final linea = LineChartBarData(
      spots: spots,
      color: color,
      barWidth: 2.5,
      isStrokeCapRound: true,
      isStrokeJoinRound: true,
      belowBarData: BarAreaData(show: true, color: color.withAlpha(50)),
      dotData: FlDotData(
        getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(
          color: Colors.white,
          radius: 5,
          strokeColor: color,
          strokeWidth: 2,
        ),
      ),
    );

    return LineChart(
      LineChartData(
        minX: 0,
        maxX: maxX,
        minY: 0,
        maxY: tope.toDouble(),
        gridData: FlGridData(
          drawVerticalLine: false,
          horizontalInterval: intervaloY,
          getDrawingHorizontalLine: (_) =>
              const FlLine(color: Color(0xFFE8D5CC), strokeWidth: 1),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false, reservedSize: 0),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false, reservedSize: 0),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: intervaloY,
              reservedSize: 30,
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                space: 6,
                child: Text(
                  value.round().toString(),
                  style: const TextStyle(fontSize: 10, color: Colors.black54),
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1,
              reservedSize: 24,
              getTitlesWidget: (value, meta) {
                final index = value.round();
                if ((value - index).abs() > 0.001 ||
                    index < 0 ||
                    index >= etiquetas.length) {
                  return const SizedBox.shrink();
                }
                return SideTitleWidget(
                  meta: meta,
                  space: 4,
                  child: Text(
                    etiquetas[index],
                    style: const TextStyle(
                      fontSize: 10.5,
                      color: Colors.black54,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        lineTouchData: LineTouchData(
          enabled: false,
          handleBuiltInTouches: false,
          getTouchedSpotIndicator: (_, indexes) => [
            for (final _ in indexes)
              const TouchedSpotIndicatorData(
                FlLine(color: Colors.transparent, strokeWidth: 0),
                FlDotData(show: false),
              ),
          ],
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => Colors.transparent,
            tooltipPadding: EdgeInsets.zero,
            tooltipMargin: 8,
            tooltipBorder: BorderSide.none,
            fitInsideHorizontally: true,
            fitInsideVertically: true,
            getTooltipItems: (touchedSpots) => [
              for (final spot in touchedSpots)
                LineTooltipItem(
                  spot.y.toInt().toString(),
                  TextStyle(
                    fontSize: 11,
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
        lineBarsData: [linea],
        showingTooltipIndicators: [
          for (final spot in spots)
            ShowingTooltipIndicators([LineBarSpot(linea, 0, spot)]),
        ],
      ),
    );
  }
}

class GraficoDona extends StatelessWidget {
  final List<double> valores;
  final List<Color> colores;
  final String centro;
  final String sub;

  const GraficoDona(
    this.valores,
    this.colores,
    this.centro,
    this.sub, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final sections = [
      for (int i = 0; i < valores.length; i++)
        if (valores[i] > 0)
          PieChartSectionData(
            value: valores[i],
            color: colores[i % colores.length],
            radius: 50,
            showTitle: false,
          ),
    ];

    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 100,
          height: 100,
          child: PieChart(
            PieChartData(
              sections: sections,
              centerSpaceRadius: 28,
              sectionsSpace: 2,
              startDegreeOffset: -90,
              pieTouchData: PieTouchData(enabled: false),
            ),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              centro,
              style: const TextStyle(
                fontSize: 24,
                color: Color(0xFF8E1B3E),
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              sub,
              style: const TextStyle(fontSize: 11, color: Colors.black54),
            ),
          ],
        ),
      ],
    );
  }
}

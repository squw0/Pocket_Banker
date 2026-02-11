import 'dart:math';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

class AssetChart extends StatelessWidget {
  final List<FlSpot> spots;
  final bool isLoading;
  final String currencySymbol;
  final String timeframe;

  const AssetChart({
    super.key,
    required this.spots,
    required this.isLoading,
    required this.currencySymbol,
    required this.timeframe,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return _buildContainer(
        child: const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    }
    if (spots.isEmpty) {
      return _buildContainer(
        child: const Center(
          child: Text("No Data", style: TextStyle(color: Colors.white)),
        ),
      );
    }

    // Statystyki do linii (Min, Max, Avg)
    double minY = spots.map((e) => e.y).reduce(min);
    double maxY = spots.map((e) => e.y).reduce(max);
    double avgY = spots.map((e) => e.y).reduce((a, b) => a + b) / spots.length;

    // Skalowanie osi Y z marginesem
    double range = maxY - minY;
    if (range == 0) range = maxY * 0.1;
    final axisMinY = minY - (range * 0.15);
    final axisMaxY = maxY + (range * 0.15);

    // Obliczanie dat dla osi X (Start i End)
    final now = DateTime.now();
    DateTime startDate = now;
    if (timeframe == '1D') {
      startDate = now.subtract(const Duration(days: 1));
    } else if (timeframe == '1W')
      // ignore: curly_braces_in_flow_control_structures
      startDate = now.subtract(const Duration(days: 7));
    else if (timeframe == '1M')
      // ignore: curly_braces_in_flow_control_structures
      startDate = now.subtract(const Duration(days: 30));
    else if (timeframe == '1Y')
      // ignore: curly_braces_in_flow_control_structures
      startDate = now.subtract(const Duration(days: 365));
    else
      // ignore: curly_braces_in_flow_control_structures
      startDate = now.subtract(const Duration(days: 365 * 5));

    // Format daty w rogach
    String startLabel = DateFormat('d.MM').format(startDate);
    String endLabel = DateFormat('d.MM').format(now);
    if (timeframe == '1Y' || timeframe == 'All') {
      startLabel = DateFormat('d.MM.yyyy').format(startDate);
      endLabel = DateFormat('d.MM.yyyy').format(now);
    } else if (timeframe == '1D') {
      startLabel = DateFormat('HH:mm').format(startDate);
      endLabel = DateFormat('HH:mm').format(now);
    }

    return _buildContainer(
      child: Stack(
        children: [
          LineChart(
            LineChartData(
              minY: axisMinY,
              maxY: axisMaxY,
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),

              titlesData: const FlTitlesData(
                show: true,
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
              ),

              // Linie Min, Max, Avg
              extraLinesData: ExtraLinesData(
                horizontalLines: [
                  HorizontalLine(
                    y: minY,
                    color: Colors.red.withValues(alpha: 0.3),
                    label: HorizontalLineLabel(
                      show: true,
                      alignment: Alignment.topRight,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 9,
                      ),
                      labelResolver: (_) =>
                          'Min: $currencySymbol${minY.toStringAsFixed(2)}',
                    ),
                  ),
                  HorizontalLine(
                    y: maxY,
                    color: Colors.green.withValues(alpha: 0.3),
                    label: HorizontalLineLabel(
                      show: true,
                      alignment: Alignment.bottomRight,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 9,
                      ),
                      labelResolver: (_) =>
                          'Max: $currencySymbol${maxY.toStringAsFixed(2)}',
                    ),
                  ),
                  HorizontalLine(
                    y: avgY,
                    color: Colors.orange.withValues(alpha: 0.3),
                    dashArray: [5, 5],
                    label: HorizontalLineLabel(
                      show: true,
                      alignment: Alignment.topRight,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 9,
                      ),
                      labelResolver: (_) => 'Avg',
                    ),
                  ),
                ],
              ),

              lineBarsData: [
                LineChartBarData(
                  spots: spots,
                  isCurved: true,
                  color: Colors.white,
                  barWidth: 2.5,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(
                    show: true,
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withValues(alpha: 0.3),
                        Colors.transparent,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ],

              // Tooltip (Godzina/Dzień/Rok)
              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipColor: (_) => Colors.white,
                  getTooltipItems: (touchedSpots) {
                    return touchedSpots.map((spot) {
                      // Obliczamy datę dla danego punktu (interpolacja)
                      int index = spot.x.toInt();
                      int totalPoints = spots.length;
                      int totalDurationSeconds = now
                          .difference(startDate)
                          .inSeconds;

                      // Zabezpieczenie przed dzieleniem przez zero
                      int secondsToAdd = totalPoints > 1
                          ? ((index / (totalPoints - 1)) * totalDurationSeconds)
                                .round()
                          : 0;

                      DateTime pointDate = startDate.add(
                        Duration(seconds: secondsToAdd),
                      );

                      String dateStr;
                      if (timeframe == '1D') {
                        dateStr = DateFormat('HH:mm').format(pointDate);
                      } else if (timeframe == '1W' || timeframe == '1M')
                        // ignore: curly_braces_in_flow_control_structures
                        dateStr = DateFormat('d MMM').format(pointDate);
                      else
                        // ignore: curly_braces_in_flow_control_structures
                        dateStr = DateFormat('MMM yyyy').format(pointDate);

                      return LineTooltipItem(
                        '$dateStr\n$currencySymbol${spot.y.toStringAsFixed(2)}',
                        const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    }).toList();
                  },
                ),
              ),
            ),
          ),

          // DATY W ROGACH
          Positioned(
            bottom: 0,
            left: 0,
            child: Text(
              startLabel,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 10,
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Text(
              endLabel,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContainer({required Widget child}) {
    return Container(
      height: 260,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF373B44), Color(0xFF4286f4)],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4286f4).withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

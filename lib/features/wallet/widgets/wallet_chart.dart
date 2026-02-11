import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/providers/currency_provider.dart';
import 'package:pocket_banker/services/portfolio_service.dart';

class WalletChart extends StatefulWidget {
  const WalletChart({super.key});

  @override
  State<WalletChart> createState() => _WalletChartState();
}

class _WalletChartState extends State<WalletChart> {
  final PortfolioService _portfolioService = PortfolioService();
  List<FlSpot> _spots = [];
  bool _isLoading = true;
  double _totalValue = 0.0;

  @override
  void initState() {
    super.initState();
    _generateChartData();
  }

  Future<void> _generateChartData() async {
    // Pobierz aktywa
    final assets = await _portfolioService.getPortfolioAssets();

    // pobierz aktualne dane rynkowe
    final marketData = await _portfolioService.getCurrentMarketData(assets);

    double currentTotal = 0.0;
    for (var asset in assets) {
      // Wyciągnij cenę z obiektu AssetMarketData
      final price = marketData[asset.assetSymbol]?.price ?? asset.purchasePrice;
      currentTotal += price * asset.quantity;
    }

    // Generuj wykres wstecz (Random Walk)
    final points = _generateMockPoints(currentTotal);

    if (mounted) {
      setState(() {
        _totalValue = currentTotal;
        _spots = points;
        _isLoading = false;
      });
    }
  }

  List<FlSpot> _generateMockPoints(double endValue) {
    if (endValue == 0) return [];

    final List<FlSpot> spots = [];
    final Random random = Random();
    double value = endValue;
    int count = 30; // Ostatnie 30 dni

    List<double> values = [value];
    for (int i = 0; i < count; i++) {
      // Niewielka zmienność (1-3%)
      double change = (random.nextDouble() - 0.5) * (endValue * 0.03);
      value -= change;
      // Zabezpieczenie przed ujemną wartością portfela
      if (value < 0) value = 0;
      values.add(value);
    }
    values = values.reversed.toList();

    for (int i = 0; i < values.length; i++) {
      spots.add(FlSpot(i.toDouble(), values[i]));
    }
    return spots;
  }

  @override
  Widget build(BuildContext context) {
    final currencyProvider = Provider.of<CurrencyProvider>(context);
    final rate = currencyProvider.exchangeRate;
    final symbol = currencyProvider.currencySymbol;

    if (_isLoading) {
      return Container(
        height: 220,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: _boxDecoration(context),
        child: const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    }

    if (_spots.isEmpty || _totalValue == 0) {
      return Container(
        height: 220,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: _boxDecoration(context),
        child: const Center(
          child: Text(
            "Dodaj aktywa, aby zobaczyć wykres",
            style: TextStyle(color: Colors.white70),
          ),
        ),
      );
    }

    // Przeliczenie punktów na wybraną walutę
    final displaySpots = _spots.map((s) => FlSpot(s.x, s.y * rate)).toList();

    double minY = displaySpots.map((e) => e.y).reduce(min);
    double maxY = displaySpots.map((e) => e.y).reduce(max);
    double range = maxY - minY;
    if (range == 0) range = maxY * 0.1;

    final now = DateTime.now();
    final startDate = now.subtract(const Duration(days: 30));
    final startLabel = DateFormat('d.MM').format(startDate);
    final endLabel = DateFormat('d.MM').format(now);

    return Container(
      height: 220,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: _boxDecoration(context),
      child: Stack(
        children: [
          LineChart(
            LineChartData(
              minY: minY - (range * 0.2),
              maxY: maxY + (range * 0.2),
              gridData: const FlGridData(show: false),
              titlesData: const FlTitlesData(show: false),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: displaySpots,
                  isCurved: true,
                  color: Colors.white,
                  barWidth: 3,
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
              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipColor: (_) => Colors.white,
                  getTooltipItems: (touchedSpots) {
                    return touchedSpots.map((spot) {
                      return LineTooltipItem(
                        '$symbol${spot.y.toStringAsFixed(2)}',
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
          // Etykiety dat w rogach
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

  BoxDecoration _boxDecoration(BuildContext context) {
    return BoxDecoration(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF373B44), Color(0xFF4286f4)],
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF4286f4).withValues(alpha: 0.3),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}

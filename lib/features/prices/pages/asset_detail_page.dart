import 'dart:math';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/models/asset_model.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/providers/currency_provider.dart';
import '../widgets/asset_header.dart';
import '../widgets/asset_chart.dart';
import '../widgets/timeframe_selector.dart';
import '../widgets/asset_performance.dart';

class AssetDetailPage extends StatefulWidget {
  final Asset asset;
  final String displayName;

  const AssetDetailPage({
    super.key,
    required this.asset,
    required this.displayName,
  });

  @override
  State<AssetDetailPage> createState() => _AssetDetailPageState();
}

class _AssetDetailPageState extends State<AssetDetailPage> {
  String _selectedTimeframe = '1D';
  bool _isLoadingChartData = false;
  final Map<String, List<FlSpot>> _chartDataCache = {};

  double? _monthlyChange;
  double? _yearlyChange;

  @override
  void initState() {
    super.initState();
    _loadChartData(_selectedTimeframe);
    _generateHistoricalChanges();
  }

  void _generateHistoricalChanges() {
    setState(() {
      _monthlyChange =
          widget.asset.changePercent * 1.5 + (Random().nextDouble() * 2);
      _yearlyChange =
          widget.asset.changePercent * 4.0 + (Random().nextDouble() * 5);
    });
  }

  Future<void> _loadChartData(String timeframe) async {
    if (_chartDataCache.containsKey(timeframe)) {
      if (mounted) setState(() => _selectedTimeframe = timeframe);
      return;
    }

    if (mounted) {
      setState(() {
        _isLoadingChartData = true;
        _selectedTimeframe = timeframe;
      });
    }

    await Future.delayed(const Duration(milliseconds: 300));

    final points = _generateMockPoints(timeframe, widget.asset.price);

    if (mounted) {
      setState(() {
        _chartDataCache[timeframe] = points;
        _isLoadingChartData = false;
      });
    }
  }

  List<FlSpot> _generateMockPoints(String timeframe, double basePrice) {
    final List<FlSpot> spots = [];
    final Random random = Random();
    double price = basePrice;
    int count;
    double volatility;

    switch (timeframe) {
      case '1D':
        count = 24;
        volatility = 0.005;
        break; // Co godzinę
      case '1W':
        count = 7;
        volatility = 0.015;
        break; // Co dzień
      case '1M':
        count = 30;
        volatility = 0.04;
        break; // Co dzień
      case '1Y':
        count = 12;
        volatility = 0.15;
        break; // Co miesiąc
      case 'All':
      default:
        count = 50;
        volatility = 0.30;
        break;
    }

    // Generujemy wstecz
    List<double> prices = [price];
    for (int i = 0; i < count; i++) {
      double change = (random.nextDouble() - 0.5) * 2 * volatility;
      price = price * (1 - change);
      prices.add(price);
    }
    prices = prices.reversed.toList();

    for (int i = 0; i < prices.length; i++) {
      spots.add(FlSpot(i.toDouble(), prices[i]));
    }
    return spots;
  }

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;
    final currencyProvider = Provider.of<CurrencyProvider>(context);
    final double rate = currencyProvider.exchangeRate;
    final String symbol = currencyProvider.currencySymbol;
    final double displayPrice = widget.asset.price * rate;
    final rawSpots = _chartDataCache[_selectedTimeframe] ?? [];
    final displaySpots = rawSpots.map((s) => FlSpot(s.x, s.y * rate)).toList();

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(t.prices),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            AssetHeader(
              asset: widget.asset,
              displayName: widget.displayName,
              displayPrice: displayPrice,
              currencySymbol: symbol,
            ),

            const SizedBox(height: 24),

            // Wykres
            AssetChart(
              spots: displaySpots,
              isLoading: _isLoadingChartData,
              currencySymbol: symbol,
              timeframe: _selectedTimeframe,
            ),

            const SizedBox(height: 16),

            TimeframeSelector(
              selectedTimeframe: _selectedTimeframe,
              onTap: _loadChartData,
            ),

            const SizedBox(height: 24),

            AssetPerformance(
              t: t,
              change24h: widget.asset.changePercent,
              changeMonthly: _monthlyChange,
              changeYearly: _yearlyChange,
              currentPrice: displayPrice,
              currencySymbol: symbol,
            ),
          ],
        ),
      ),
    );
  }
}

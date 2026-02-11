import 'dart:math';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/providers/currency_provider.dart';
import 'package:pocket_banker/models/portfolio_asset.dart';
import 'package:pocket_banker/features/prices/widgets/asset_chart.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/services/portfolio_service.dart';

class WalletChartSection extends StatefulWidget {
  final List<PortfolioAsset> assets;
  final Map<String, AssetMarketData> marketData;
  final String timeframe;
  final bool isLoading;

  const WalletChartSection({
    super.key,
    required this.assets,
    required this.marketData,
    required this.timeframe,
    required this.isLoading,
  });

  @override
  State<WalletChartSection> createState() => _WalletChartSectionState();
}

class _WalletChartSectionState extends State<WalletChartSection> {
  @override
  Widget build(BuildContext context) {
    final currencyProvider = Provider.of<CurrencyProvider>(context);
    final rate = currencyProvider.exchangeRate;
    final symbol = currencyProvider.currencySymbol;
    final t = Provider.of<LanguageProvider>(context).translations;

    if (widget.isLoading) {
      return const SizedBox(
        height: 250,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (widget.assets.isEmpty) {
      return Container(
        height: 250,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF373B44),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            t.addAssetsToSeeChart,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    final spots = _generatePortfolioSpots(
      widget.timeframe,
      widget.assets,
      widget.marketData,
      rate,
    );

    return AssetChart(
      spots: spots,
      isLoading: false,
      currencySymbol: symbol,
      timeframe: widget.timeframe,
    );
  }

  List<FlSpot> _generatePortfolioSpots(
    String timeframe,
    List<PortfolioAsset> assets,
    Map<String, AssetMarketData> marketData,
    double rate,
  ) {
    final List<FlSpot> spots = [];
    final now = DateTime.now();
    DateTime startDate;
    int pointsCount;

    // Konfiguracja interwału
    switch (timeframe) {
      case '1D':
        startDate = now.subtract(const Duration(hours: 24));
        pointsCount = 24;
        break;
      case '1W':
        startDate = now.subtract(const Duration(days: 7));
        pointsCount = 28;
        break;
      case '1M':
        startDate = now.subtract(const Duration(days: 30));
        pointsCount = 30;
        break;
      case '1Y':
        startDate = now.subtract(const Duration(days: 365));
        pointsCount = 52;
        break;
      case 'All':
      default:
        startDate = now.subtract(const Duration(days: 365 * 3));
        pointsCount = 60;
        break;
    }

    final int totalDurationSeconds = now.difference(startDate).inSeconds;
    final Random random = Random(42);

    // Mapa: ID Assetu -> Lista cen historycznych (mockowana na podstawie obecnej ceny)
    Map<String, List<double>> assetPriceHistories = {};

    for (var asset in assets) {
      //  Używamy aktualnej ceny rynkowej jako bazy
      double currentRealPrice =
          marketData[asset.assetSymbol]?.price ?? asset.purchasePrice;

      List<double> prices = [currentRealPrice];
      double tempPrice = currentRealPrice;

      // Generujemy historię WSTECZ od obecnej ceny
      for (int i = 0; i < pointsCount; i++) {
        double volatility = 0.02;
        // Symulacja ruchu ceny wstecz
        double change = (random.nextDouble() - 0.5) * 2 * volatility;
        tempPrice = tempPrice * (1 - change);
        prices.add(tempPrice);
      }
      // Odwracamy, żeby mieć od najstarszej do najnowszej
      assetPriceHistories[asset.id] = prices.reversed.toList();
    }

    // Sumowanie wartości portfela
    for (int i = 0; i <= pointsCount; i++) {
      double portfolioValueAtPoint = 0.0;
      int secondsToAdd = ((i / pointsCount) * totalDurationSeconds).round();
      DateTime pointDate = startDate.add(Duration(seconds: secondsToAdd));

      for (var asset in assets) {
        // Jeśli w tym punkcie czasu jeszcze nie mieliśmy assetu -> 0
        if (asset.purchaseDate.isAfter(pointDate)) {
          continue;
        }

        List<double> history = assetPriceHistories[asset.id]!;
        int priceIndex = i >= history.length ? history.length - 1 : i;
        double priceAtPoint = history[priceIndex];

        portfolioValueAtPoint += priceAtPoint * asset.quantity;
      }

      spots.add(FlSpot(i.toDouble(), portfolioValueAtPoint * rate));
    }

    return spots;
  }
}

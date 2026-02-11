import 'package:pocket_banker/models/asset_model.dart';
import 'package:pocket_banker/core/constants/asset_constants.dart';
import 'dart:math';

class MarketDataService {
  Future<List<Asset>> getAssetsByCategory(String categoryKey) async {
    final rawAssets = AssetConstants.assetsByCategory[categoryKey];

    if (rawAssets == null) {
      return [];
    }

    return rawAssets.map((data) {
      final symbol = data['symbol'] ?? '';
      return Asset(
        name: data['name'] ?? '',
        symbol: symbol,
        price: _getMockPrice(symbol),
        changePercent: _getMockChange(symbol),
        imageUrl: data['image'] ?? '',
        unit: data['unit'],
      );
    }).toList();
  }

  double _getMockPrice(String symbol) {
    const mockPrices = {
      // Krypto
      'BTC': 63500.0,
      'ETH': 3400.0,
      'SOL': 145.0,
      'ADA': 0.45,
      'XRP': 0.60,
      'DOT': 7.20,
      // Akcje
      'AAPL': 175.0,
      'MSFT': 420.0,
      'GOOGL': 160.0,
      'AMZN': 178.0,
      'TSLA': 180.0,
      'NVDA': 900.0,
      // Metale
      'XAU': 2350.0, // Złoto
      'XAG': 28.50, // Srebro
      'XPT': 950.0, // Platyna
      'XPD': 1050.0, // Pallad
      'HG': 4.50, // Miedź
      'AL': 2500.0, // Aluminium
      // ETF
      'SPY': 510.0,
      'QQQ': 440.0,
      'VTI': 260.0,
      'IWM': 205.0,
      'GLD': 215.0,
      'EEM': 42.0,
      // Forex
      'EUR/USD': 1.08,
      'GBP/USD': 1.26,
      'USD/JPY': 151.0,
      'USD/CHF': 0.90,
      'USD/CAD': 1.36,
      'AUD/USD': 0.65,
      // Indeksy
      '^GSPC': 5200.0,
      '^DJI': 39000.0,
      '^IXIC': 16300.0,
      '^RUT': 2070.0,
      '^FTSE': 7900.0,
      '^GDAXI': 18200.0,
      // Surowce
      'CL': 85.0, // Ropa
      'NG': 1.80, // Gaz
      'ZC': 430.0, // Kukurydza
      'ZW': 550.0, // Pszenica
      'ZS': 1180.0, // Soja
      'CC': 9500.0, // Kakao
    };

    if (mockPrices.containsKey(symbol)) {
      return mockPrices[symbol]!;
    }

    // Fallback: Jeśli symbolu nie ma na liście, generuj losową cenę,
    // ale użyj hashCode symbolu jako seeda, żeby cena była stała dla danego aktywa
    final random = Random(symbol.hashCode);
    return (random.nextDouble() * 100.0) + 10.0;
  }

  double _getMockChange(String symbol) {
    // Generuje zmianę od -5% do +5%
    final random = Random(
      symbol.hashCode + DateTime.now().day,
    ); // Zmiana raz dziennie
    return (random.nextDouble() * 10.0) - 5.0;
  }
}

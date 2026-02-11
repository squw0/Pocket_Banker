import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/portfolio_asset.dart';

class AssetMarketData {
  final double price;
  final double change24h;

  AssetMarketData({required this.price, required this.change24h});
}

class PortfolioService {
  static String get metalApiKey => dotenv.env['METAL_API_KEY'] ?? '';

  static const Map<String, String> cryptoIdMap = {
    'BTC': 'bitcoin',
    'ETH': 'ethereum',
    'SOL': 'solana',
    'ADA': 'cardano',
    'BNB': 'binancecoin',
    'XRP': 'ripple',
    'DOGE': 'dogecoin',
    'DOT': 'polkadot',
    'LTC': 'litecoin',
    'LINK': 'chainlink',
  };

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Dio _dio = Dio();

  // Cache: Symbol -> {price, change24h}
  static final Map<String, AssetMarketData> _marketDataCache = {};
  static DateTime? _lastCacheTime;
  static const Duration _cacheDuration = Duration(minutes: 5);

  static final Map<String, double> _historicalPriceCache = {};
  static DateTime? _lastApiCall;
  static const Duration _minTimeBetweenCalls = Duration(milliseconds: 1500);

  String? get _userId => FirebaseAuth.instance.currentUser?.uid;

  Future<void> _waitForRateLimit() async {
    if (_lastApiCall != null) {
      final timeSinceLastCall = DateTime.now().difference(_lastApiCall!);
      if (timeSinceLastCall < _minTimeBetweenCalls) {
        await Future.delayed(_minTimeBetweenCalls - timeSinceLastCall);
      }
    }
    _lastApiCall = DateTime.now();
  }

  String _getHistoricalCacheKey(String symbol, String type, DateTime date) {
    return '${symbol}_${type}_${date.toIso8601String().substring(0, 10)}';
  }

  String? _getSymbolFromCoinId(String coinId) {
    for (var entry in cryptoIdMap.entries) {
      if (entry.value == coinId) return entry.key;
    }
    return null;
  }

  // --- FIRESTORE OPERATIONS ---

  Future<List<PortfolioAsset>> getPortfolioAssets() async {
    if (_userId == null) return [];
    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(_userId)
          .collection('portfolio')
          .orderBy('purchaseDate', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => PortfolioAsset.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    } catch (e) {
      debugPrint('Error loading portfolio: $e');
      return [];
    }
  }

  Future<void> addAsset(PortfolioAsset asset) async {
    if (_userId == null) throw Exception('User not logged in');
    try {
      await _firestore
          .collection('users')
          .doc(_userId)
          .collection('portfolio')
          .doc(asset.id)
          .set(asset.toJson());
    } catch (e) {
      debugPrint('Error adding asset: $e');
      rethrow;
    }
  }

  Future<void> updateAsset(PortfolioAsset asset) async {
    if (_userId == null) throw Exception('User not logged in');
    try {
      await _firestore
          .collection('users')
          .doc(_userId)
          .collection('portfolio')
          .doc(asset.id)
          .update(asset.toJson());
    } catch (e) {
      debugPrint('Error updating asset: $e');
      rethrow;
    }
  }

  Future<void> removeAsset(String id) async {
    if (_userId == null) throw Exception('User not logged in');
    try {
      await _firestore
          .collection('users')
          .doc(_userId)
          .collection('portfolio')
          .doc(id)
          .delete();
    } catch (e) {
      debugPrint('Error removing asset: $e');
      rethrow;
    }
  }

  Future<Map<String, AssetMarketData>> getCurrentMarketData(
    List<PortfolioAsset> assets,
  ) async {
    final now = DateTime.now();

    if (_lastCacheTime != null &&
        now.difference(_lastCacheTime!) < _cacheDuration &&
        _marketDataCache.isNotEmpty) {
      debugPrint('Returning cached market data');
      return Map.from(_marketDataCache);
    }

    Map<String, AssetMarketData> newMarketData = {};

    final cryptoAssets = assets.where((a) => a.assetType == 'crypto').toList();
    final metalAssets = assets.where((a) => a.assetType == 'metal').toList();

    if (cryptoAssets.isNotEmpty) {
      await _fetchCurrentCryptoData(cryptoAssets, newMarketData);
    }

    if (metalAssets.isNotEmpty) {
      await _fetchCurrentMetalData(metalAssets, newMarketData);
    }

    if (newMarketData.isNotEmpty) {
      _lastCacheTime = now;
      _marketDataCache.addAll(newMarketData);
      debugPrint('Cached ${newMarketData.length} assets market data');
    }

    return Map.from(_marketDataCache);
  }

  Future<void> _fetchCurrentCryptoData(
    List<PortfolioAsset> assets,
    Map<String, AssetMarketData> dataMap,
  ) async {
    try {
      await _waitForRateLimit();
      final ids = assets
          .map((a) => cryptoIdMap[a.assetSymbol])
          .where((id) => id != null)
          .toSet()
          .join(',');

      if (ids.isEmpty) return;

      final response = await _dio.get(
        'https://api.coingecko.com/api/v3/coins/markets',
        queryParameters: {
          'vs_currency': 'usd',
          'ids': ids,
          'order': 'market_cap_desc',
          'sparkline': false,
        },
        options: Options(receiveTimeout: const Duration(seconds: 10)),
      );

      for (var coin in response.data) {
        final symbol = _getSymbolFromCoinId(coin['id']);
        if (symbol != null) {
          dataMap[symbol] = AssetMarketData(
            price: (coin['current_price'] as num).toDouble(),
            change24h:
                (coin['price_change_percentage_24h'] as num?)?.toDouble() ??
                0.0,
          );
        }
      }
    } catch (e) {
      debugPrint('Error fetching crypto data: $e');
    }
  }

  Future<void> _fetchCurrentMetalData(
    List<PortfolioAsset> assets,
    Map<String, AssetMarketData> dataMap,
  ) async {
    try {
      await _waitForRateLimit();
      final symbols = assets.map((a) => a.assetSymbol).toSet().join(',');
      if (symbols.isEmpty) return;

      final response = await _dio.get(
        'https://api.metalpriceapi.com/v1/latest',
        queryParameters: {
          'api_key': metalApiKey,
          'base': 'USD',
          'currencies': symbols,
        },
        options: Options(receiveTimeout: const Duration(seconds: 10)),
      );

      if (response.data != null && response.data['rates'] != null) {
        final rates = response.data['rates'] as Map<String, dynamic>;
        rates.forEach((symbol, rate) {
          final pricePerUnit = 1 / (rate as num).toDouble();
          dataMap[symbol] = AssetMarketData(
            price: pricePerUnit,
            change24h: 0.0,
          );
        });
      }
    } catch (e) {
      debugPrint('Error fetching metal data: $e');
    }
  }

  Future<double?> getHistoricalPrice(
    String symbol,
    String type,
    DateTime date,
  ) async {
    final cacheKey = _getHistoricalCacheKey(symbol, type, date);
    if (_historicalPriceCache.containsKey(cacheKey)) {
      return _historicalPriceCache[cacheKey];
    }
    await _waitForRateLimit();
    double? price;
    if (type == 'crypto') {
      price = await _getCryptoHistoricalPrice(symbol, date);
    } else if (type == 'metal') {
      price = await _getMetalHistoricalPrice(symbol, date);
    }
    if (price != null) {
      _historicalPriceCache[cacheKey] = price;
    }
    return price;
  }

  Future<double?> _getCryptoHistoricalPrice(
    String symbol,
    DateTime date,
  ) async {
    final coinId = cryptoIdMap[symbol];
    if (coinId == null) return null;
    try {
      final formattedDate =
          '${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}';
      final response = await _dio.get(
        'https://api.coingecko.com/api/v3/coins/$coinId/history',
        queryParameters: {'date': formattedDate, 'localization': 'false'},
      );
      if (response.data['market_data']?['current_price']?['usd'] != null) {
        return (response.data['market_data']['current_price']['usd'] as num)
            .toDouble();
      }
    } catch (e) {
      debugPrint('Error fetching historical crypto ($symbol): $e');
    }
    return null;
  }

  Future<double?> _getMetalHistoricalPrice(String symbol, DateTime date) async {
    return null;
  }
}

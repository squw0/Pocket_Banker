import 'package:flutter/material.dart';
import 'package:pocket_banker/services/market_data_service.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/features/shared/widgets/custom_tabbar.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'generic_asset_page.dart';

class PricePage extends StatefulWidget {
  const PricePage({super.key});

  @override
  State<PricePage> createState() => _PricePageState();
}

class _PricePageState extends State<PricePage> {
  final _marketDataService = MarketDataService();

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;

    return DefaultTabController(
      length: 9,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: Column(
          children: [
            CustomTabBar(
              tabs: [
                t.crypto,
                t.metals,
                t.stocks,
                t.forex,
                t.indices,
                t.etfs,
                t.mutualFunds,
                t.bonds,
                t.commodities,
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  // Przekazujemy funkcję anonimową która wywołuje serwis z odpowiednim kluczem
                  GenericAssetPage(
                    fetchFunction: () =>
                        _marketDataService.getAssetsByCategory('Crypto'),
                    assetType: 'crypto',
                  ),
                  GenericAssetPage(
                    fetchFunction: () =>
                        _marketDataService.getAssetsByCategory('Metals'),
                    assetType: 'metal',
                  ),
                  GenericAssetPage(
                    fetchFunction: () =>
                        _marketDataService.getAssetsByCategory('Stocks'),
                    assetType: 'stock',
                  ),
                  GenericAssetPage(
                    fetchFunction: () =>
                        _marketDataService.getAssetsByCategory('Forex'),
                    assetType: 'forex',
                  ),
                  GenericAssetPage(
                    fetchFunction: () =>
                        _marketDataService.getAssetsByCategory('Indices'),
                    assetType: 'index',
                  ),
                  GenericAssetPage(
                    fetchFunction: () =>
                        _marketDataService.getAssetsByCategory('ETF'),
                    assetType: 'etf',
                  ),
                  GenericAssetPage(
                    fetchFunction: () =>
                        _marketDataService.getAssetsByCategory('Mutual Funds'),
                    assetType: 'fund',
                  ),
                  GenericAssetPage(
                    fetchFunction: () =>
                        _marketDataService.getAssetsByCategory('Bonds'),
                    assetType: 'bond',
                  ),
                  GenericAssetPage(
                    fetchFunction: () =>
                        _marketDataService.getAssetsByCategory('Commodities'),
                    assetType: 'commodity',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

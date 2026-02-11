import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/models/grouped_asset.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/features/wallet/widgets/wallet_asset_tile.dart';
import 'package:pocket_banker/services/portfolio_service.dart';

class WalletAssetsList extends StatelessWidget {
  final List<GroupedAsset> groupedAssets;
  final Map<String, AssetMarketData> marketData;

  const WalletAssetsList({
    super.key,
    required this.groupedAssets,
    required this.marketData,
  });

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;

    if (groupedAssets.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            children: [
              const Icon(
                Icons.account_balance_wallet_outlined,
                size: 64,
                color: Colors.grey,
              ),
              const SizedBox(height: 16),
              Text(
                t.noAssetsInPortfolio,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: groupedAssets.length,
      itemBuilder: (context, index) {
        final item = groupedAssets[index];
        final change24h = marketData[item.symbol]?.change24h ?? 0.0;

        return WalletAssetTile(
          symbol: item.symbol,
          name: item.name,
          quantity: item.totalQuantity,
          currentPrice: item.currentPrice,
          avgPurchasePrice: item.avgPurchasePrice,
          imageUrl: item.imageUrl,
          assetType: item.type,
          marketChange24h: change24h,
        );
      },
    );
  }
}

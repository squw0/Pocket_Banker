import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/models/portfolio_asset.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'dart:math';

class AssetSelectorView extends StatelessWidget {
  final List<PortfolioAsset> assets;
  final Function(String symbol, List<PortfolioAsset> history) onAssetSelected;
  final VoidCallback onClose;

  const AssetSelectorView({
    super.key,
    required this.assets,
    required this.onAssetSelected,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;

    // Grupowanie aktywów
    Map<String, List<PortfolioAsset>> groupedAssets = {};
    for (var asset in assets) {
      if (!groupedAssets.containsKey(asset.assetSymbol)) {
        groupedAssets[asset.assetSymbol] = [];
      }
      groupedAssets[asset.assetSymbol]!.add(asset);
    }

    return Column(
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                t.selectAssetToEdit,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            IconButton(icon: const Icon(Icons.close), onPressed: onClose),
          ],
        ),
        const SizedBox(height: 16),
        // Lista Aktywów
        Expanded(
          child: ListView.builder(
            itemCount: groupedAssets.length,
            itemBuilder: (context, index) {
              final symbol = groupedAssets.keys.elementAt(index);
              final list = groupedAssets[symbol]!;
              final asset = list.first;

              return Card(
                elevation: 0,
                color: Theme.of(
                  context,
                ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: Theme.of(
                      context,
                    ).colorScheme.outline.withValues(alpha: 0.2),
                  ),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: _buildIcon(context, asset),
                  title: Text(
                    asset.assetName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('${list.length} ${t.positions}'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => onAssetSelected(symbol, list),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildIcon(BuildContext context, PortfolioAsset asset) {
    if (asset.imageUrl != null && asset.imageUrl!.isNotEmpty) {
      return CircleAvatar(
        backgroundImage: CachedNetworkImageProvider(asset.imageUrl!),
      );
    }
    return CircleAvatar(
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      child: Text(
        asset.assetSymbol.substring(0, min(2, asset.assetSymbol.length)),
        style: TextStyle(
          color: Theme.of(context).colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

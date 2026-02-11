import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/models/asset_model.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/providers/currency_provider.dart';
import 'package:pocket_banker/features/prices/pages/asset_detail_page.dart';
import 'package:pocket_banker/features/shared/widgets/custom_asset_name_helper.dart';

class AssetTile extends StatelessWidget {
  final Asset asset;
  final String assetType;

  const AssetTile({super.key, required this.asset, this.assetType = 'other'});

  bool _isValidImageUrl(String url) {
    return url.isNotEmpty && url.startsWith('http');
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final currencyProvider = Provider.of<CurrencyProvider>(context);

    final t = languageProvider.translations;
    final isPositive = asset.changePercent >= 0;

    // Przeliczanie waluty
    final double displayPrice = asset.price * currencyProvider.exchangeRate;
    final String symbol = currencyProvider.currencySymbol;

    final displayName = AssetNameHelper.getTranslatedName(
      asset.symbol,
      asset.name,
      t,
      assetType,
    );

    // Budowanie stringa z ceną i jednostką
    String priceText = '$symbol${displayPrice.toStringAsFixed(2)}';
    if (asset.unit != null && asset.unit!.isNotEmpty) {
      priceText += ' / ${asset.unit}';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Theme.of(context).colorScheme.secondary,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  AssetDetailPage(asset: asset, displayName: displayName),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          leading: CircleAvatar(
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            radius: 24,
            child: _isValidImageUrl(asset.imageUrl)
                ? ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: asset.imageUrl,
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      errorWidget: (context, url, error) =>
                          _buildSymbolText(context),
                    ),
                  )
                : _buildSymbolText(context),
          ),
          title: Text(
            displayName,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          subtitle: Text(
            asset.symbol,
            style: TextStyle(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Wyświetlanie ceny z jednostką
              Text(
                priceText,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: isPositive
                      ? Colors.green.withValues(alpha: 0.15)
                      : Colors.red.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '${isPositive ? '+' : ''}${asset.changePercent.toStringAsFixed(2)}%',
                  style: TextStyle(
                    color: isPositive ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSymbolText(BuildContext context) {
    return Text(
      asset.symbol.length > 4 ? asset.symbol.substring(0, 4) : asset.symbol,
      style: TextStyle(
        color: Theme.of(context).colorScheme.onPrimaryContainer,
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

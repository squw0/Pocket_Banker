import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/models/asset_model.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/providers/currency_provider.dart';
import 'package:pocket_banker/features/prices/pages/asset_detail_page.dart';
import 'package:pocket_banker/features/shared/widgets/custom_asset_name_helper.dart';
import 'package:pocket_banker/core/utils/app_formatters.dart';

class WalletAssetTile extends StatelessWidget {
  final String symbol;
  final String name;
  final double quantity;
  final double currentPrice;
  final double avgPurchasePrice;
  final String imageUrl;
  final String assetType;
  final double marketChange24h;

  const WalletAssetTile({
    super.key,
    required this.symbol,
    required this.name,
    required this.quantity,
    required this.currentPrice,
    required this.avgPurchasePrice,
    required this.imageUrl,
    required this.assetType,
    required this.marketChange24h,
  });

  String _getUnit() {
    if (assetType == 'metal') return 'g';
    if (['CL', 'NG'].contains(symbol)) return 'bbl';
    if (['ZC', 'ZW', 'ZS'].contains(symbol)) return 'bu';
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;
    final currencyProvider = Provider.of<CurrencyProvider>(context);
    final rate = currencyProvider.exchangeRate;
    final currencySymbol = currencyProvider.currencySymbol;

    final double totalValue = currentPrice * quantity * rate;

    // Zysk całkowity (Total Return) dla wyświetlania na kafelku w portfelu
    final double profitPercent = avgPurchasePrice > 0
        ? ((currentPrice - avgPurchasePrice) / avgPurchasePrice) * 100
        : 0.0;
    final bool isProfit = profitPercent >= 0;

    final displayName = AssetNameHelper.getTranslatedName(
      symbol,
      name,
      t,
      assetType,
    );
    final unit = _getUnit();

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
          // Tworzymy Asset z aktualną ceną i RYNKOWĄ zmianą 24h
          final assetForDetail = Asset(
            name: name,
            symbol: symbol,
            price: currentPrice, // Cena z API
            changePercent: marketChange24h, // Zmiana 24h z API nie Total Return
            imageUrl: imageUrl,
            unit: unit.isNotEmpty ? unit : null,
          );

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AssetDetailPage(
                asset: assetForDetail,
                displayName: displayName,
              ),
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
            child: imageUrl.isNotEmpty && imageUrl.startsWith('http')
                ? ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: imageUrl,
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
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
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          subtitle: Text(
            '${AppFormatters.smartQuantity(quantity)} ${unit.isNotEmpty ? unit : ''} $symbol',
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
              Text(
                AppFormatters.smartPrice(totalValue, currencySymbol),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: isProfit
                      ? Colors.green.withValues(alpha: 0.15)
                      : Colors.red.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  // Na kafelku wciąż pokazujemy Total Profit
                  '${isProfit ? '+' : ''}${profitPercent.toStringAsFixed(2)}%',
                  style: TextStyle(
                    color: isProfit ? Colors.green : Colors.red,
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
      symbol.length > 3 ? symbol.substring(0, 3) : symbol,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onPrimaryContainer,
        fontSize: 12,
      ),
    );
  }
}

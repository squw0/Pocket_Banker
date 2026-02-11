import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/models/portfolio_asset.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/providers/currency_provider.dart';

class EditAssetHistoryTile extends StatelessWidget {
  final PortfolioAsset asset;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const EditAssetHistoryTile({
    super.key,
    required this.asset,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;
    final currencyProvider = Provider.of<CurrencyProvider>(context);
    final symbol = currencyProvider.currencySymbol;
    final rate = currencyProvider.exchangeRate;
    final displayPrice = asset.purchasePrice * rate;

    // KAFELEK stylistyka
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      color: Theme.of(
        context,
      ).colorScheme.surfaceContainerHighest, // zmiana koloru tła
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.1),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Dane (Data, Ilość, Cena)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 16,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        DateFormat('dd/MM/yyyy').format(asset.purchaseDate),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${t.quantity}: ${asset.quantity}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    '${t.purchasePrice}: $symbol${displayPrice.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 13,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
            // Przyciski akcji NA KAFELKU
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildActionButton(
                  context,
                  icon: Icons.edit,
                  color: Theme.of(context).colorScheme.primary,
                  onTap: onEdit,
                ),
                const SizedBox(width: 12),
                _buildActionButton(
                  context,
                  icon: Icons.delete_outline,
                  color: Colors.red,
                  onTap: onDelete,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, size: 22, color: color),
        ),
      ),
    );
  }
}

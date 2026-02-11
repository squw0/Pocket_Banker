import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/models/portfolio_asset.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/providers/currency_provider.dart';

class TransactionHistoryView extends StatelessWidget {
  final List<PortfolioAsset> history;
  final VoidCallback onBack;
  final VoidCallback onClose;
  final Function(PortfolioAsset) onEditItem;
  final Function(PortfolioAsset) onDeleteItem;

  const TransactionHistoryView({
    super.key,
    required this.history,
    required this.onBack,
    required this.onClose,
    required this.onEditItem,
    required this.onDeleteItem,
  });

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;
    final currencyProvider = Provider.of<CurrencyProvider>(context);
    final symbol = currencyProvider.currencySymbol;
    final rate = currencyProvider.exchangeRate;

    return Column(
      children: [
        // Header z przyciskiem powrotu
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: onBack,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                t.isPolish ? "Wybierz transakcję" : "Select transaction",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            IconButton(icon: const Icon(Icons.close), onPressed: onClose),
          ],
        ),
        const SizedBox(height: 16),
        // Lista transakcji
        Expanded(
          child: ListView.builder(
            itemCount: history.length,
            itemBuilder: (context, index) {
              final asset = history[index];
              final displayPrice = asset.purchasePrice * rate;

              return Card(
                elevation: 2,
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: Theme.of(
                      context,
                    ).colorScheme.outline.withValues(alpha: 0.05),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              asset.assetName,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Icon(
                                  Icons.calendar_today,
                                  size: 14,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  DateFormat(
                                    'dd/MM/yyyy',
                                  ).format(asset.purchaseDate),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${t.quantity}: ${asset.quantity}',
                              style: TextStyle(
                                fontSize: 13,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            Text(
                              '${t.purchasePrice}: $symbol${displayPrice.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 13,
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Przyciski akcji
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildActionButton(
                            context,
                            icon: Icons.edit,
                            color: Theme.of(context).colorScheme.primary,
                            onTap: () => onEditItem(asset),
                          ),
                          const SizedBox(width: 12),
                          _buildActionButton(
                            context,
                            icon: Icons.delete_outline,
                            color: Colors.red,
                            onTap: () => onDeleteItem(asset),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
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
          child: Icon(icon, size: 20, color: color),
        ),
      ),
    );
  }
}

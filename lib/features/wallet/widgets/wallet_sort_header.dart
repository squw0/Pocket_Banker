import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/providers/language_provider.dart';

class WalletSortHeader extends StatelessWidget {
  final String sortBy;
  final bool sortAscending;
  final Function(String) onSort;

  const WalletSortHeader({
    super.key,
    required this.sortBy,
    required this.sortAscending,
    required this.onSort,
  });

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // Sortowanie po nazwie i wartości
          Expanded(flex: 3, child: _buildSortButton(context, t.name, 'asset')),
          Expanded(flex: 3, child: _buildSortButton(context, t.value, 'price')),
        ],
      ),
    );
  }

  Widget _buildSortButton(BuildContext context, String label, String sortType) {
    final isActive = sortBy == sortType;
    return GestureDetector(
      onTap: () => onSort(sortType),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center, // Wyśrodkowanie
        children: [
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                fontSize: 13,
                color: isActive
                    ? Theme.of(context).colorScheme.inversePrimary
                    : Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (isActive) ...[
            const SizedBox(width: 4),
            Icon(
              sortAscending ? Icons.arrow_upward : Icons.arrow_downward,
              size: 14,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
          ],
        ],
      ),
    );
  }
}

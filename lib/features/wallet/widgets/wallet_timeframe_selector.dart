import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/providers/language_provider.dart';

class WalletTimeframeSelector extends StatelessWidget {
  final String selectedTimeframe;
  final Function(String) onTap;
  final bool Function(String) isTimeframeAvailable;

  const WalletTimeframeSelector({
    super.key,
    required this.selectedTimeframe,
    required this.onTap,
    required this.isTimeframeAvailable,
  });

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;
    final frames = ['1D', '1W', '1M', '1Y', 'All'];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: frames.map((tf) {
          final isSelected = selectedTimeframe == tf;
          final isAvailable = isTimeframeAvailable(tf);

          // tłumaczenie etykiet
          String label = tf;
          if (t.isPolish) {
            if (tf == '1W') label = '1T';
            if (tf == '1Y') label = '1R';
            if (tf == 'All') label = 'MAX';
          }

          return Expanded(
            child: GestureDetector(
              onTap: isAvailable ? () => onTap(tf) : null,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 2),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isSelected
                        ? Theme.of(context).colorScheme.onPrimary
                        : (isAvailable
                              ? Theme.of(context).colorScheme.onSurface
                              : Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: 0.3)),
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

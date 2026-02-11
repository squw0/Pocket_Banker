import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/providers/language_provider.dart';

class TimeframeSelector extends StatelessWidget {
  final String selectedTimeframe;
  final Function(String) onTap;

  const TimeframeSelector({
    super.key,
    required this.selectedTimeframe,
    required this.onTap,
  });

  String _getLocalizedLabel(String key, bool isPolish) {
    if (!isPolish) return key;
    switch (key) {
      case '1D':
        return '1D';
      case '1W':
        return '1T';
      case '1M':
        return '1M';
      case '1Y':
        return '1R';
      case 'All':
        return 'Max';
      default:
        return key;
    }
  }

  @override
  Widget build(BuildContext context) {
    final frames = ['1D', '1W', '1M', '1Y', 'All'];
    final langProvider = Provider.of<LanguageProvider>(context);
    final isPolish = langProvider.locale.languageCode == 'pl';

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
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(tf),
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
                  _getLocalizedLabel(tf, isPolish),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isSelected
                        ? Theme.of(context).colorScheme.onPrimary
                        : Theme.of(context).colorScheme.onSurface,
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

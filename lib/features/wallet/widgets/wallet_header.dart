import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pocket_banker/providers/language_provider.dart';
import 'package:pocket_banker/providers/currency_provider.dart';
import 'package:pocket_banker/core/utils/app_formatters.dart';

class WalletHeader extends StatelessWidget {
  final double totalValue;

  const WalletHeader({super.key, required this.totalValue});

  @override
  Widget build(BuildContext context) {
    final t = Provider.of<LanguageProvider>(context).translations;
    final currencyProvider = Provider.of<CurrencyProvider>(context);
    final rate = currencyProvider.exchangeRate;
    final symbol = currencyProvider.currencySymbol;

    final displayValue = totalValue * rate;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.totalValue,
            style: TextStyle(
              fontSize: 13, // mniejsza czcionkę
              fontWeight: FontWeight.w500,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 2), // odstęp napisu
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              AppFormatters.smartPrice(displayValue, symbol),
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                // kolor z theme
                color: Theme.of(context).colorScheme.inversePrimary,
                letterSpacing: -0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

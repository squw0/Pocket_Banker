import 'package:flutter/material.dart';

class AssetPerformanceSection extends StatelessWidget {
  final dynamic t;
  final double change24h;
  final double? changeMonthly;
  final double? changeYearly;
  final double currentPrice;
  final String currencySymbol;

  const AssetPerformanceSection({
    super.key,
    required this.t,
    required this.change24h,
    required this.changeMonthly,
    required this.changeYearly,
    required this.currentPrice,
    required this.currencySymbol,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.performance,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 20),
          _buildRow(context, t.change24h, change24h),
          if (changeMonthly != null) ...[
            const Divider(height: 24),
            _buildRow(context, t.changeMonthly, changeMonthly!),
          ],
          if (changeYearly != null) ...[
            const Divider(height: 24),
            _buildRow(context, t.changeYearly, changeYearly!),
          ],
        ],
      ),
    );
  }

  Widget _buildRow(BuildContext context, String label, double percent) {
    final isPos = percent >= 0;
    final value = currentPrice * (percent / 100);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${isPos ? '+' : ''}${percent.toStringAsFixed(2)}%',
              style: TextStyle(
                color: isPos ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '(${isPos ? '+' : ''}$currencySymbol${value.abs().toStringAsFixed(2)})',
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

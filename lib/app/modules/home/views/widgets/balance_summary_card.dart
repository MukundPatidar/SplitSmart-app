import 'package:flutter/material.dart';

import '../../../../core/theme/theme.dart';

/// Displays an overall net balance summary banner for Groups and Friends tabs.
class BalanceSummaryCard extends StatelessWidget {
  const BalanceSummaryCard({
    super.key,
    required this.title,
    required this.amount,
    required this.subtitle,
  });

  final String title;
  final num amount;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final balanceColor = context.semantic.forBalance(amount);
    final formatted = amount.abs().toStringAsFixed(2);
    final prefix = amount > 0 ? '+' : (amount < 0 ? '-' : '');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.text.labelLarge?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                  AppSpacing.gapXs,
                  Text(
                    '$prefix₹$formatted',
                    style: AppTextStyles.amountLarge.copyWith(
                      color: balanceColor,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    subtitle,
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: context.colors.primaryContainer,
                borderRadius: AppRadius.mdAll,
              ),
              child: Icon(
                Icons.account_balance_wallet_outlined,
                color: context.colors.onPrimaryContainer,
                size: 28,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

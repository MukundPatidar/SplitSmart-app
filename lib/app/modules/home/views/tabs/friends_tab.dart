import 'package:flutter/material.dart';

import '../../../../core/theme/theme.dart';
import '../widgets/balance_summary_card.dart';
import '../widgets/tab_empty_state.dart';

/// Friends tab showing net friend balances and an action to add friends.
class FriendsTab extends StatelessWidget {
  const FriendsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        const BalanceSummaryCard(
          title: 'Friends Balance',
          amount: 0,
          subtitle: 'No pending balances with friends',
        ),
        AppSpacing.gapMd,
        TabEmptyState(
          icon: Icons.people_outline,
          title: 'No friends added yet',
          description:
              'Add friends to split individual expenses and settle up easily.',
          actionLabel: 'Add Friend',
          onAction: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Add friend coming soon')),
            );
          },
        ),
      ],
    );
  }
}

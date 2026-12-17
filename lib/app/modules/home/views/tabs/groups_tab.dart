import 'package:flutter/material.dart';

import '../../../../core/theme/theme.dart';
import '../widgets/balance_summary_card.dart';
import '../widgets/tab_empty_state.dart';

/// Groups tab showing group balances and an action to create a group.
class GroupsTab extends StatelessWidget {
  const GroupsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        const BalanceSummaryCard(
          title: 'Overall Group Balance',
          amount: 0,
          subtitle: 'You are all settled up across groups',
        ),
        AppSpacing.gapMd,
        TabEmptyState(
          icon: Icons.groups_outlined,
          title: 'No groups yet',
          description:
              'Create a group to split trips, household bills, or shared dinners.',
          actionLabel: 'Create Group',
          onAction: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Create group coming soon')),
            );
          },
        ),
      ],
    );
  }
}

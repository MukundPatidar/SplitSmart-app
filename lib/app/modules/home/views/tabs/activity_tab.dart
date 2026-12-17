import 'package:flutter/material.dart';

import '../../../../core/theme/theme.dart';
import '../widgets/tab_empty_state.dart';

/// Activity tab showing recent expense and settlement history.
class ActivityTab extends StatelessWidget {
  const ActivityTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: const [
        TabEmptyState(
          icon: Icons.receipt_long_outlined,
          title: 'No recent activity',
          description:
              'Expenses, settlements, and group updates will show up here.',
        ),
      ],
    );
  }
}

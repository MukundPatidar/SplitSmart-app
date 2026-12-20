import 'package:flutter/material.dart';

import '../../../../core/theme/theme.dart';
import '../../../../data/models/models.dart';

class GroupTile extends StatelessWidget {
  const GroupTile({super.key, required this.group});

  final Group group;

  @override
  Widget build(BuildContext context) {
    final name = group.name ?? 'Unnamed Group';
    final description = group.description;
    final initial = name.isNotEmpty ? name[0].toUpperCase() : 'G';

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        leading: CircleAvatar(
          backgroundColor: context.colors.primaryContainer,
          foregroundColor: context.colors.onPrimaryContainer,
          child: Text(
            initial,
            style: context.text.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: context.colors.onPrimaryContainer,
            ),
          ),
        ),
        title: Text(
          name,
          style: context.text.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: (description != null && description.isNotEmpty)
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.xxs),
                  Text(
                    description,
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              )
            : SizedBox(),
        trailing: Icon(
          Icons.chevron_right,
          color: context.colors.onSurfaceVariant,
        ),
        onTap: () {
          // Future navigation to group detail view if needed
        },
      ),
    );
  }
}

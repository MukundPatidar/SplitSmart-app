import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/theme.dart';
import '../../controllers/home_controller.dart';

/// Account tab showing profile summary, app preferences, and sign out.
class AccountTab extends GetView<HomeController> {
  const AccountTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: context.colors.primaryContainer,
                  child: Icon(
                    Icons.person_outline,
                    size: 28,
                    color: context.colors.onPrimaryContainer,
                  ),
                ),
                AppSpacing.gapMd,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SplitSmart Account',
                        style: context.text.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        'Manage your profile and preferences',
                        style: context.text.bodySmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        AppSpacing.gapMd,
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.notifications_outlined),
                title: const Text('Notifications'),
                subtitle: const Text('Expense reminders and updates'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _showComingSoon(context, 'Notifications'),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.currency_rupee),
                title: const Text('Default Currency'),
                subtitle: const Text('INR (₹)'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _showComingSoon(context, 'Currency settings'),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.lock_outline),
                title: const Text('Security'),
                subtitle: const Text('Password and session'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _showComingSoon(context, 'Security settings'),
              ),
            ],
          ),
        ),
        AppSpacing.gapLg,
        Obx(
          () => OutlinedButton.icon(
            onPressed: controller.isLoggingOut.value ? null : controller.logout,
            style: OutlinedButton.styleFrom(
              foregroundColor: context.colors.error,
              side: BorderSide(color: context.colors.error),
            ),
            icon: controller.isLoggingOut.value
                ? SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: context.colors.error,
                    ),
                  )
                : const Icon(Icons.logout),
            label: const Text('Log Out'),
          ),
        ),
      ],
    );
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature coming soon')),
    );
  }
}

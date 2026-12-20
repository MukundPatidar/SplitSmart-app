import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/theme.dart';
import '../../../../utils/validator.dart';
import '../../controllers/home_controller.dart';
import '../local_widget/group_tile.dart';
import '../widgets/balance_summary_card.dart';
import '../widgets/tab_empty_state.dart';

/// Groups tab showing group balances, list of groups, and creation dialog.
class GroupsTab extends GetView<HomeController> {
  const GroupsTab({super.key});

  void _showCreateGroupBottomSheet(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final descController = TextEditingController();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: AppSpacing.md,
            right: AppSpacing.md,
            top: AppSpacing.md,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + AppSpacing.md,
          ),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Create New Group', style: ctx.text.titleLarge),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(ctx).pop(),
                    ),
                  ],
                ),
                AppSpacing.gapSm,
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Group Name *',
                    hintText: 'e.g. Goa Trip, Apartment 302',
                    prefixIcon: Icon(Icons.group_outlined),
                  ),
                  validator: Validator.groupName,
                  textInputAction: TextInputAction.next,
                  autofocus: true,
                ),
                AppSpacing.gapSm,
                TextFormField(
                  controller: descController,
                  decoration: const InputDecoration(
                    labelText: 'Description (Optional)',
                    hintText: 'e.g. Shared expenses for hotel & food',
                    prefixIcon: Icon(Icons.description_outlined),
                  ),
                  maxLines: 2,
                ),
                AppSpacing.gapLg,
                Obx(
                  () => FilledButton(
                    onPressed: controller.isCreatingGroup.value
                        ? null
                        : () async {
                            if (formKey.currentState?.validate() ?? false) {
                              final success = await controller.createGroup(
                                name: nameController.text,
                                description: descController.text,
                              );
                              if (success && ctx.mounted) {
                                Navigator.of(ctx).pop();
                              }
                            }
                          },
                    child: controller.isCreatingGroup.value
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Create Group'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: controller.fetchGroups,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          const BalanceSummaryCard(
            title: 'Overall Group Balance',
            amount: 0,
            subtitle: 'You are all settled up across groups',
          ),
          AppSpacing.gapMd,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Your Groups',
                style: context.text.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton.icon(
                onPressed: () => _showCreateGroupBottomSheet(context),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Create Group'),
              ),
            ],
          ),
          AppSpacing.gapSm,
          Obx(() {
            if (controller.isLoadingGroups.value && controller.groups.isEmpty) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.xxl),
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (controller.groupError.value.isNotEmpty &&
                controller.groups.isEmpty) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: context.colors.error,
                        size: 40,
                      ),
                      AppSpacing.gapSm,
                      Text(
                        'Failed to load groups',
                        style: context.text.titleMedium,
                      ),
                      AppSpacing.gapXs,
                      Text(
                        controller.groupError.value,
                        style: context.text.bodyMedium?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      AppSpacing.gapMd,
                      OutlinedButton.icon(
                        onPressed: controller.fetchGroups,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Try Again'),
                      ),
                    ],
                  ),
                ),
              );
            }

            if (controller.groups.isEmpty) {
              return TabEmptyState(
                icon: Icons.groups_outlined,
                title: 'No groups yet',
                description:
                    'Create a group to split trips, household bills, or shared dinners.',
                actionLabel: 'Create Group',
                onAction: () => _showCreateGroupBottomSheet(context),
              );
            }

            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.groups.length,
              separatorBuilder: (context, index) => AppSpacing.gapSm,
              itemBuilder: (ctx, index) {
                final group = controller.groups[index];
                return GroupTile(group: group);
              },
            );
          }),
        ],
      ),
    );
  }
}

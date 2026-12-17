import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/theme.dart';
import '../controllers/home_controller.dart';
import 'tabs/account_tab.dart';
import 'tabs/activity_tab.dart';
import 'tabs/friends_tab.dart';
import 'tabs/groups_tab.dart';

class _HomeTabDestination {
  const _HomeTabDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.page,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final Widget page;
}

/// Main home shell containing the 4 primary tabs and bottom navigation bar.
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  static const _tabs = <_HomeTabDestination>[
    _HomeTabDestination(
      label: 'Groups',
      icon: Icons.groups_outlined,
      selectedIcon: Icons.groups,
      page: GroupsTab(),
    ),
    _HomeTabDestination(
      label: 'Friends',
      icon: Icons.people_outline,
      selectedIcon: Icons.people,
      page: FriendsTab(),
    ),
    _HomeTabDestination(
      label: 'Activity',
      icon: Icons.receipt_long_outlined,
      selectedIcon: Icons.receipt_long,
      page: ActivityTab(),
    ),
    _HomeTabDestination(
      label: 'Account',
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
      page: AccountTab(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(_tabs[controller.currentIndex.value].label),
        ),
      ),
      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex.value,
          children: _tabs.map((tab) => tab.page).toList(growable: false),
        ),
      ),
      bottomNavigationBar: Obx(
        () => DecoratedBox(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: context.colors.outlineVariant),
            ),
          ),
          child: NavigationBar(
            selectedIndex: controller.currentIndex.value,
            onDestinationSelected: controller.changeTab,
            destinations: _tabs
                .map(
                  (tab) => NavigationDestination(
                    icon: Icon(tab.icon),
                    selectedIcon: Icon(tab.selectedIcon),
                    label: tab.label,
                  ),
                )
                .toList(growable: false),
          ),
        ),
      ),
    );
  }
}

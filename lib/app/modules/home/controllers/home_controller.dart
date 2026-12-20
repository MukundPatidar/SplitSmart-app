import 'package:get/get.dart';

import '../../../data/models/group.dart';
import '../../../data/services/api/auth_service.dart';
import '../../../data/services/api/group_service.dart';
import '../../../routes/app_pages.dart';

/// State controller for the main [HomeView] shell and its 4 bottom-bar tabs.
class HomeController extends GetxController {
  HomeController({AuthService? authService, GroupService? groupService})
    : _authService = authService ?? AuthService(),
      _groupService = groupService ?? GroupService();

  static const int tabCount = 4;

  final AuthService _authService;
  final GroupService _groupService;

  final currentIndex = 0.obs;
  final isLoggingOut = false.obs;

  final groups = <Group>[].obs;
  final isLoadingGroups = false.obs;
  final groupError = ''.obs;
  final isCreatingGroup = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchGroups();
  }

  /// Switches the active bottom navigation tab if [index] is in range.
  void changeTab(int index) {
    if (index < 0 || index >= tabCount) return;
    currentIndex.value = index;
  }

  /// Fetches the group list from the backend API.
  Future<void> fetchGroups() async {
    isLoadingGroups.value = true;
    groupError.value = '';
    try {
      final result = await _groupService.fetchGroups();
      groups.assignAll(result);
    } catch (e) {
      final message = e.toString().replaceFirst('Exception: ', '');
      groupError.value = message;
    } finally {
      isLoadingGroups.value = false;
    }
  }

  /// Creates a new group via API and prepends it to [groups].
  Future<bool> createGroup({required String name, String? description}) async {
    if (isCreatingGroup.value) return false;
    isCreatingGroup.value = true;
    try {
      final newGroup = await _groupService.createGroup(
        name: name,
        description: description,
      );
      groups.insert(0, newGroup);
      Get.snackbar(
        'Success',
        'Group "${newGroup.name}" created successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
      return true;
    } catch (e) {
      final message = e.toString().replaceFirst('Exception: ', '');
      Get.snackbar(
        'Error',
        message.isEmpty ? 'Failed to create group' : message,
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    } finally {
      isCreatingGroup.value = false;
    }
  }

  /// Clears the stored auth token and navigates back to the login screen.
  Future<void> logout() async {
    if (isLoggingOut.value) return;
    isLoggingOut.value = true;
    try {
      await _authService.logout();
      Get.offAllNamed(Routes.LOGIN);
    } finally {
      isLoggingOut.value = false;
    }
  }
}

import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../../services/api/auth_service.dart';

/// State controller for the main [HomeView] shell and its 4 bottom-bar tabs.
class HomeController extends GetxController {
  HomeController({AuthService? authService})
      : _authService = authService ?? AuthService();

  static const int tabCount = 4;

  final AuthService _authService;

  final currentIndex = 0.obs;
  final isLoggingOut = false.obs;

  /// Switches the active bottom navigation tab if [index] is in range.
  void changeTab(int index) {
    if (index < 0 || index >= tabCount) return;
    currentIndex.value = index;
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

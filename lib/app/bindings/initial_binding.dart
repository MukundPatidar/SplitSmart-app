import 'package:get/get.dart';

/// App-wide dependencies (services, repositories, API clients) that should
/// live for the whole app lifetime. Register them here with
/// `Get.put(..., permanent: true)` or `Get.lazyPut(..., fenix: true)`.
class InitialBinding extends Bindings {
  @override
  void dependencies() {}
}

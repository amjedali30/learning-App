import 'package:get/get.dart';

import '../core/app_routes.dart';
import '../view/bottomnav.dart';

class OnboardingController extends GetxController {
  void next() => Get.toNamed(Routes.onboarding2);
  void skip() => Get.offAllNamed(Routes.home);
  void goToPage2() {
    Get.toNamed(Routes.onboarding2);
  }

  void goHome() {
    Get.offAll(() => MainShell());
  }
}

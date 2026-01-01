import 'package:get/get.dart';

import '../core/app_routes.dart';
import '../model/homeModel.dart';
import '../service/apiServices.dart';
import '../view/streakScreen.dart';

class HomeController extends GetxController {
  final isLoading = true.obs;
  final error = ''.obs;
  final homeData = Rxn<HomeModel>();

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  void navigateToStreak() {
    Get.toNamed(Routes.streak);
  }

  Future<void> fetchHomeData() async {
    try {
      isLoading(true);
      final response = await ApiService.get('home.php');
      homeData.value = HomeModel.fromJson(response);
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading(false);
    }
  }
}

import 'package:get/get.dart';
import '../model/streakModule.dart';
import '../service/apiServices.dart';

class StreakController extends GetxController {
  final isLoading = true.obs;
  final streak = Rxn<StreakResponse>();

  @override
  void onInit() {
    super.onInit();
    fetchStreak();
  }

  Future<void> fetchStreak() async {
    try {
      isLoading(true);
      final res = await ApiService.get('streak.php');
      streak.value = StreakResponse.fromJson(res);
    } finally {
      isLoading(false);
    }
  }
}

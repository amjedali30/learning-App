import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:learningapp/view/home.dart';
import 'package:learningapp/view/onboardingScreen2.dart';
import 'package:learningapp/view/streakScreen.dart';
import 'package:learningapp/view/subjectScreen.dart';

import '../view/onboardingPage.dart';

class Routes {
  static const onboarding1 = '/onboarding1';
  static const onboarding2 = '/onboarding2';
  static const home = '/home';
  static const subjects = '/subjects';
  static const streak = '/streak';
}

class AppRoutes {
  static final pages = [
    GetPage(name: Routes.onboarding1, page: () => OnboardingScreen1()),
    GetPage(name: Routes.onboarding2, page: () => OnboardingScreen2()),
    GetPage(name: Routes.home, page: () => HomeView()),
    GetPage(name: Routes.subjects, page: () => SubjectsScreen()),
    GetPage(name: Routes.streak, page: () => StreakScreen()),
  ];
}

import 'package:get/get.dart';
import '../modules/splash/splash_binding.dart';
import '../modules/splash/splash_screen.dart';
import '../modules/onboarding/onboarding_binding.dart';
import '../modules/onboarding/onboarding_screen.dart';
import '../modules/auth/auth_binding.dart';
import '../modules/auth/auth_screen.dart';
import '../modules/bottom_nav/bottom_nav_binding.dart';
import '../modules/bottom_nav/bottom_nav_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.SPLASH, page: () => const SplashScreen(), binding: SplashBinding()),
    GetPage(name: Routes.ONBOARDING, page: () => const OnboardingScreen(), binding: OnboardingBinding()),
    GetPage(name: Routes.AUTH, page: () => const AuthScreen(), binding: AuthBinding()),
    GetPage(name: Routes.HOME, page: () => const BottomNavScreen(), binding: BottomNavBinding()),
  ];
}

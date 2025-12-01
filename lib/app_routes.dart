import 'package:get/get.dart';
import 'features/auth/views/splash_view.dart';
import 'features/auth/views/onboarding_view.dart';
import 'features/auth/views/login_view.dart';
import 'features/auth/views/signup_view.dart';
import 'features/auth/views/reset_password_view.dart';
import 'features/auth/views/email_verification_view.dart';
import 'features/auth/views/home_view.dart';
import 'features/auth/bindings/auth_binding.dart';

class Routes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const signup = '/signup';
  static const reset = '/reset';
  static const verify = '/verify';
  static const home = '/home';
}

class AppPages {
  static final pages = [
    GetPage(name: Routes.splash, page: () => SplashView(), binding: AuthBinding()),
    GetPage(name: Routes.onboarding, page: () => OnboardingView()),
    GetPage(name: Routes.login, page: () => LoginView()),
    GetPage(name: Routes.signup, page: () => SignUpView()),
    GetPage(name: Routes.reset, page: () => ResetPasswordView()),
    GetPage(name: Routes.verify, page: () => EmailVerificationView()),
    GetPage(name: Routes.home, page: () => HomeView()),
  ];
}

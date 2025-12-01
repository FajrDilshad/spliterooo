import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/utils/toast.dart';
import '../../auth/views/home_view.dart';
import '../../auth/views/email_verification_view.dart';
import '../../../app_routes.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  // Observable variables
  RxBool isLoading = false.obs;
  Rx<User?> firebaseUser = Rx<User?>(null);

  @override
  void onInit() {
    super.onInit();
    // Bind user stream
    firebaseUser.bindStream(_authService.authStateChanges());
    ever(firebaseUser, _handleAuthChanged);
  }

  void _handleAuthChanged(User? user) {
    if (user == null) {
      // User logged out
      Get.offAllNamed(Routes.login);
    } else if (!user.emailVerified) {
      // User logged in but email not verified
      Get.offAll(() => EmailVerificationView());
    } else {
      // User logged in and verified
      Get.offAll(() => HomeView());
    }
  }

  /// Sign Up
  Future<void> signUp(String email, String password) async {
    try {
      isLoading.value = true;
      await _authService.signUp(email, password);
      Toast.showSuccess('Account created! Please verify your email.');
      await sendVerification();
    } catch (e) {
      Toast.showError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// Sign In
  Future<void> signIn(String email, String password) async {
    try {
      isLoading.value = true;
      await _authService.signIn(email, password);
      // Email verification handled in _handleAuthChanged
    } catch (e) {
      Toast.showError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// Logout
  Future<void> logout() async {
    try {
      await _authService.signOut();
      Toast.showInfo('Logged out');
    } catch (e) {
      Toast.showError(e.toString());
    }
  }

  /// Change Password
  Future<void> changePassword(String newPassword) async {
    try {
      await _authService.changePassword(newPassword);
      Toast.showSuccess('Password changed successfully');
    } catch (e) {
      Toast.showError(e.toString());
    }
  }

  /// Send Verification Email
  Future<void> sendVerification() async {
    try {
      await _authService.sendEmailVerification();
      Toast.showSuccess('Verification email sent!');
    } catch (e) {
      Toast.showError(e.toString());
    }
  }

  /// Reload User
  Future<void> reloadUser() async {
    try {
      await _authService.reloadUser();
      Toast.showSuccess('User reloaded!');
    } catch (e) {
      Toast.showError(e.toString());
    }
  }

  /// Reset Password
  Future<void> resetPassword(String email) async {
    try {
      await _authService.sendPasswordResetEmail(email);
      Toast.showSuccess('Reset email sent!');
    } catch (e) {
      Toast.showError(e.toString());
    }
  }
}

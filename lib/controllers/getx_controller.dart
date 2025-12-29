import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../auth/auth_service.dart';
import '../pages/dashboard_page.dart';
import '../pages/login_page.dart';

class AuthController extends GetxController {

  final formKey = GlobalKey<FormState>().obs;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  var isLoading = false.obs;


  Future<void> authenticate() async {
    if (!formKey.value.currentState!.validate()) return;
    if (isLoading.value) return;

    isLoading.value = true;
    EasyLoading.show(status: 'Verifying admin access...');

    final email = emailController.text.trim();
    final password = passwordController.text;

    try {
      final result = await AuthService.loginAdmin(email, password);

      if (result == true) {
        _handleLoginSuccess();
      } else {
        _handleLoginFailure();
      }
    } catch (e) {
      _handleLoginError(e.toString());
    } finally {
      FocusManager.instance.primaryFocus?.unfocus();
      isLoading.value = false;
      EasyLoading.dismiss();

    }
  }

  void _handleLoginSuccess() {
    // Clear sensitive data
    emailController.clear();
    passwordController.clear();

    Get.snackbar(
      '✅ Login Successful',
      'Welcome Admin!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      duration: Duration(seconds: 2),
    );

    // Navigate to dashboard
    Future.delayed(Duration(milliseconds: 1000), () {
      Get.offAll(() => DashboardPage());
    });
  }

  void _handleLoginFailure() {
    Get.snackbar(
      '❌ Access Denied',
      'Invalid credentials or insufficient admin privileges',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );

    // Clear password for security
    passwordController.clear();
    emailController.clear();
  }

  void _handleLoginError(String error) {
    Get.snackbar(
      '⚠️ Login Error',
      error,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.orange,
      colorText: Colors.white,
    );
  }

  Future<void> logout() async {
    try {
      EasyLoading.show(status: 'Signing out...');
      await AuthService.logout();

      Get.snackbar(
        '👋 Logged Out',
        'You have been successfully signed out',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );

      // Navigate to login page and remove all routes
      Get.offAll(() => LoginPage());
    } catch (e) {
      Get.snackbar(
        '❌ Logout Error',
        'Failed to sign out: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      EasyLoading.dismiss();
    }
  }

  // Check if user already has a valid admin session
  Future<void> checkExistingSession() async {
    try {
      final isAdmin = await AuthService.isCurrentUserAdmin();
      if (isAdmin) {
        Get.offAll(() => DashboardPage());
      }
    } catch (e) {
      // Silent fail - user will stay on login page
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

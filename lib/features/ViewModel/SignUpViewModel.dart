// features/auth/viewmodel/signup_view_model.dart
import 'package:flutter/material.dart';

class SignUpViewModel extends ChangeNotifier {
  /// Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  /// State
  bool isLoading = false;
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  /// Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    notifyListeners();
  }

  /// Sign Up Logic
  void signUp() {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      debugPrint('❌ جميع الحقول مطلوبة');
      return;
    }

    if (password != confirmPassword) {
      debugPrint('❌ كلمات المرور غير متطابقة');
      return;
    }

    isLoading = true;
    notifyListeners();

    /// هنا لاحقًا:
    /// API CALL / Firebase / Backend

    debugPrint('✅ SignUp: $name | $email | $password');

    isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}

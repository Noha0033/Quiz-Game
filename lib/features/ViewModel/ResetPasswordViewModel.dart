import 'package:flutter/material.dart';

class ResetPasswordViewModel extends ChangeNotifier {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  String? passwordError;
  String? confirmPasswordError;

  void validate() {
    passwordError = passwordController.text.isEmpty ? 'كلمة المرور مطلوبة' : null;
    confirmPasswordError = confirmPasswordController.text.isEmpty
        ? 'تأكيد كلمة المرور مطلوب'
        : (confirmPasswordController.text != passwordController.text
        ? 'كلمة المرور غير مطابقة'
        : null);
    notifyListeners();
  }

  bool get isValid => passwordError == null && confirmPasswordError == null;

  String get password => passwordController.text;

  void disposeControllers() {
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}

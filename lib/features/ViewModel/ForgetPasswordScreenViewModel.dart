// file: features/ViewModel/ForgetPasswordViewModel.dart
import 'package:flutter/material.dart';

class ForgetPasswordViewModel extends ChangeNotifier {
  // Controller للإيميل أو رقم الهاتف
  final TextEditingController emailController = TextEditingController();

  // حالة التحميل
  bool isLoading = false;

  // رسالة الخطأ
  String? errorMessage;

  // تحقق / إرسال طلب "نسيت كلمة المرور"
  Future<void> submitForgetPassword() async {
    final input = emailController.text.trim();

    // التحقق من صحة الإدخال
    if (input.isEmpty) {
      errorMessage = "الرجاء إدخال البريد الإلكتروني أو رقم الهاتف";
      notifyListeners();
      return;
    }

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // هنا ضع المنطق الفعلي للإرسال للسيرفر
      await Future.delayed(const Duration(seconds: 2)); // محاكاة تأخير
      // بعد نجاح العملية يمكنك التنقل لواجهة التحقق
      print("تم إرسال OTP إلى: $input");

    } catch (e) {
      errorMessage = "حدث خطأ. حاول مرة أخرى";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
}

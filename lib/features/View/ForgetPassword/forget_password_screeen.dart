// file: features/View/ForgetPassword/forget_password_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/TextField _Widget.dart';
import '../../../core/widgets/card_container.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../../../core/widgets/primary_button.dart';
import '../../ViewModel/ForgetPasswordScreenViewModel.dart';
import '../ResetPassword/reset_password_screen.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeService _themeService = ThemeService();
    final isDark = context.watch<ThemeService>().isDark;
    return ChangeNotifierProvider(
      create: (_) => ForgetPasswordViewModel(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor:isDark?AppColors.darktheme: AppColors.colors_red,
        body: SafeArea(
          child: Stack(
            children: [
              // الخلفية
              SizedBox.expand(
                child: Image.asset(
                  "assets/images/Frame5.png",
                  fit: BoxFit.cover,
                ),
              ),

              // زر الرجوع
              const Positioned(
                top: 0,
                left: 0,
                child: CustomBackButton(),
              ),

              // المحتوى
              Center(
                child: SingleChildScrollView(
                  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                  physics: const BouncingScrollPhysics(),
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.topCenter,
                    children: [
                      // الكرت الأبيض
                      Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: CardContainer(
                          width: 336,
                          height: 420,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Consumer<ForgetPasswordViewModel>(
                            builder: (context, vm, _) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  const SizedBox(height: 120),

                                  // العنوان
                                  const Text(
                                    'نسيت كلمة المرور',
                                    style: TextStyle(
                                      fontFamily: 'Cairo',
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.black
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  // الوصف
                                  const Text(
                                    textAlign: TextAlign.right,
                                    'قم بادخال البريد الالكتروني أو رقم الهاتف المستخدم عند انشاء الحساب',
                                    style: TextStyle(
                                      fontFamily: 'Cairo',
                                      fontSize: 12,
                                      color: Colors.black45,
                                      fontWeight: FontWeight.bold,
                                      height: 1.8,
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  // TextField للإيميل / رقم الهاتف
                                  AppTextField(
                                    hint: 'رقم الهاتف / البريد الإلكتروني',
                                    icon: Icons.person,
                                    controller: vm.emailController,
                                  ),

                                  const SizedBox(height: 12),

                                  // عرض رسالة الخطأ إذا وجدت
                                  if (vm.errorMessage != null)
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 8),
                                      child: Text(
                                        vm.errorMessage!,
                                        style: const TextStyle(color: Colors.red, fontSize: 12),
                                      ),
                                    ),
                                  const SizedBox(height: 24),
                                  // زر التحقق
                                  PrimaryButton(
                                    text: vm.isLoading ? 'جاري الإرسال...' : 'التالي',
                                    backgroundColor:isDark?AppColors.darktheme: AppColors.colors_red,
                                    textColor: Colors.white,
                                    onPressed: vm.isLoading
                                        ? null
                                        : () { Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                        const ResetPasswordScreen(),
                                      ),
                                    );

                                    },
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),

                      // اللوجو فوق الكرت
                      Positioned(
                        top: -140,
                        child: Image.asset(
                          "assets/images/Group376.png",
                          width: 260,
                          height: 270,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

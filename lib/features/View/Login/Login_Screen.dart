import 'package:flutter/material.dart';
import 'package:game/features/View/ForgetPassword/forget_password_screeen.dart';
import 'package:game/features/View/Sign_up/Sign_up_Screen.dart';
import 'package:provider/provider.dart';

import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/TextField _Widget.dart';
import '../../../core/widgets/card_container.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../../../core/widgets/primary_button.dart';
import '../../ViewModel/LoginViewModel.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final ThemeService _themeService = ThemeService();


  // Controllers لكل حقل
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    return ChangeNotifierProvider(
      create: (_) => LoginViewModel(),
      child: Scaffold(
        resizeToAvoidBottomInset: true, // 🔥 مهم
        backgroundColor: isDark?AppColors.darktheme:AppColors.colors_red,
        body: SafeArea(
          child: Stack(
            children: [
              /// الخلفية
              SizedBox.expand(
                child: Image.asset(
                  "assets/images/Frame5.png",
                  fit: BoxFit.cover,
                ),
              ),

              /// زر الرجوع
              const Positioned(
                top: 0,
                left: 0,
                child: CustomBackButton(),
              ),

              /// المحتوى
              Center(
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior.onDrag,
                  physics: const BouncingScrollPhysics(),
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.topCenter,
                    children: [
                      /// الكرت الأبيض
                      Padding(
                        padding: const EdgeInsets.only(top: 40),
                        child: CardContainer(
                          width: 350,
                          height: 529,
                          padding: const EdgeInsets.only(left: 30, right: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const SizedBox(height: 110),

                              /// العنوان
                              const Text(
                                'مرحباً، أهلاً بعودتك',
                                style: TextStyle(
                                  fontFamily: 'Tajawal',
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                    color: AppColors.black

                                ),
                              ),

                              /// الوصف
                              const Text(
                                'قم بتسجيل الدخول إلى حسابك',
                                style: TextStyle(
                                  fontFamily: 'Tajawal',
                                  fontSize: 12,
                                  color: Colors.black54,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 24),

                              /// Email / Username
                              AppTextField(
                                hint: 'اسم المستخدم / البريد الإلكتروني',
                                icon: Icons.person,
                                controller: emailController,
                              ),

                              const SizedBox(height: 12),

                              /// Password
                              AppTextField(
                                hint: 'كلمة المرور',
                                icon: Icons.lock,
                                isPassword: true,
                                controller: passwordController,
                              ),

                              const SizedBox(height: 8),

                              GestureDetector(
                                onTap: () {
                                  // هنا ضع واجهة إعادة تعيين كلمة المرور
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const ForgetPasswordScreen(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'نسيت كلمة المرور؟',
                                  style: TextStyle(
                                    fontFamily: 'Tajawal',
                                    fontSize: 12,
                                    color: isDark?AppColors.darktheme:AppColors.colors_red,
                                    fontWeight: FontWeight.w800,
                                    decoration: TextDecoration.underline,
                                    // لإظهار خط تحتي كالرابط
                                  ),
                                ),
                              ),

                              const SizedBox(height: 20),

                              /// زر تسجيل الدخول
                              PrimaryButton(
                                text: 'تسجيل دخول',
                                backgroundColor: isDark?AppColors.darktheme:AppColors.colors_red,
                                textColor: Colors.white,
                                onPressed: () {
                                  // جمع البيانات لاستخدامها لاحقًا
                                  String email = emailController.text;
                                  String password = passwordController.text;

                                  print('Email: $email');
                                  print('Password: $password');

                                  // هنا يمكن إضافة Future API أو التحقق من البيانات
                                },
                              ),

                              const SizedBox(height: 14),

                              /// إنشاء حساب
                              Center(
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: 20, left: 15, right: 15),
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                          const SignUpScreen(),
                                        ),
                                      );
                                    },
                                    child: RichText(
                                      textDirection: TextDirection.rtl,
                                      text: TextSpan(
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontFamily: 'Tajawal',
                                          color: AppColors.black,
                                        ),
                                        children: [
                                          const TextSpan(
                                            text: 'ليس لديك حساب مسبقًا ؟',
                                          ),
                                          TextSpan(
                                            text: ' قم بإنشاء حساب الاّن ! ',
                                            style:  TextStyle(
                                              fontSize: 13,
                                              color: isDark?AppColors.darktheme:AppColors.colors_red,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),

                      /// اللوجو (فوق الكرت)
                      Positioned(
                        top: -120,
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

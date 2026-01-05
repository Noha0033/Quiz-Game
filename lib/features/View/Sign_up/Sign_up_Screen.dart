import 'package:flutter/material.dart';
import 'package:game/core/widgets/ImageButton.dart';
import 'package:game/features/View/Login/Login_Screen.dart';
import 'package:provider/provider.dart';

import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/TextField _Widget.dart';
import '../../../core/widgets/card_container.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../../../core/widgets/primary_button.dart';
import '../../ViewModel/LoginViewModel.dart';
import '../Verification/verification_Screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final ThemeService _themeService = ThemeService();

  // Controllers لكل حقل
  late TextEditingController usernameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  @override
  void initState() {
    super.initState();
    usernameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    return ChangeNotifierProvider(
      create: (_) => LoginViewModel(),
      child: Scaffold(
        resizeToAvoidBottomInset: true, // 🔥 مهم
        backgroundColor: isDark?AppColors.darktheme:AppColors.colors_orange,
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
                        padding: const EdgeInsets.only(top: 50),
                        child: CardContainer(
                          width: 350,
                          height: 630,
                          padding: const EdgeInsets.only(left: 30, right: 15),
                          child: Consumer<LoginViewModel>(
                            builder: (context, vm, _) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  const SizedBox(height: 80),

                                  /// العنوان
                                  const Text(
                                    'أهلا بكم',
                                    style: TextStyle(
                                      fontFamily: 'Tajawal',
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                        color: AppColors.black

                                    ),
                                  ),

                                  /// الوصف
                                  const Text(
                                    'قم بإنشاء حساب وأدخل المنافسة',
                                    style: TextStyle(
                                        fontFamily: 'Tajawal',
                                        fontSize: 12,
                                        color: Colors.black45,
                                        fontWeight: FontWeight.bold),
                                  ),

                                  const SizedBox(height: 24),

                                  /// Username
                                  AppTextField(
                                    hint: 'اسم المستخدم',
                                    icon: Icons.person,
                                    controller: usernameController,
                                  ),
                                  const SizedBox(height: 12),

                                  /// Email / Phone
                                  AppTextField(
                                    hint: 'رقم الهاتف / البريد الإلكتروني',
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
                                  const SizedBox(height: 12),

                                  /// Confirm Password
                                  AppTextField(
                                    hint: 'تأكيد كلمة المرور',
                                    icon: Icons.lock,
                                    isPassword: true,
                                    controller: confirmPasswordController,
                                  ),
                                  const SizedBox(height: 12),

                                  /// زر تسجيل
                                  PrimaryButton(
                                    text: 'تسجيل دخول',
                                    backgroundColor: isDark?AppColors.darktheme:AppColors.colors_orange,
                                    textColor: Colors.white,
                                    onPressed: () {
                                      // جمع البيانات لإرسالها أو استخدامها
                                      String username = usernameController.text;
                                      String email = emailController.text;
                                      String password = passwordController.text;
                                      String confirmPassword =
                                          confirmPasswordController.text;

                                      // مثال: طباعة البيانات
                                      print('Username: $username');
                                      print('Email: $email');
                                      print('Password: $password');
                                      print('Confirm Password: $confirmPassword');

                                      // الانتقال لشاشة التحقق
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                          const VerificationScreen(),
                                        ),
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 12),

                                  Row(
                                    children: [
                                      Expanded(
                                        child: Divider(
                                          thickness: 1,
                                          color:isDark?AppColors.darktheme: AppColors.colors_orange,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 9,
                                        ),
                                        child: Text(
                                          'أو انشاء حساب باستخدام',
                                          style: TextStyle(
                                              fontSize: 14,
                                              color: isDark?AppColors.darktheme: AppColors.colors_orange,
                                              fontFamily: 'Tajawal'),
                                        ),
                                      ),
                                      Expanded(
                                        child: Divider(
                                          thickness: 1,
                                          color: isDark?AppColors.darktheme: AppColors.colors_orange,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 22),

                                  Row(
                                    children: [
                                       SizedBox(width: 5),
                                      isDark? BorderImageButton(
                                        image: 'assets/images/Frame 13(2).png',
                                        borderColor: isDark?AppColors.darktheme: AppColors.colors_orange,
                                        borderWidth: 1,
                                        onTap: () {},
                                      ):
                                      BorderImageButton(
                                        image: 'assets/images/Frame13.png',
                                        borderColor: isDark?AppColors.darktheme: AppColors.colors_orange,
                                        borderWidth: 1,
                                        onTap: () {},
                                      ),
                                      const SizedBox(width: 18),
                                      BorderImageButton(
                                        image: 'assets/images/Frame14.png',
                                        borderColor: isDark?AppColors.darktheme: AppColors.colors_orange,
                                        borderWidth: 1,
                                        onTap: () {},
                                      ),
                                    ],
                                  ),

                                  /// تسجيل الدخول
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
                                              const LoginScreen(),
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
                                                text: 'لديك حساب مسبقًا ؟ ',
                                              ),
                                              TextSpan(
                                                text: ' قم بتسجيل الدخول !',
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  color: isDark?AppColors.darktheme: AppColors.colors_orange,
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
                              );
                            },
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

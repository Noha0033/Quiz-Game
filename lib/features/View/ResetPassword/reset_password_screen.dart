import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/TextField _Widget.dart';
import '../../../core/widgets/card_container.dart';

/// ✅ ViewModel الخاص بالواجهة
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

/// ✅ واجهة Reset Password كاملة كـ StatefulWidget
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final ThemeService _themeService = ThemeService();

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    return ChangeNotifierProvider(
      create: (_) => ResetPasswordViewModel(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: isDark?AppColors.darktheme:AppColors.colors_orange,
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
                        padding: const EdgeInsets.only(top: 20),
                        child: CardContainer(
                          width: 336,
                          height: 460,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Consumer<ResetPasswordViewModel>(
                            builder: (context, vm, _) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  const SizedBox(height: 130),

                                  // العنوان
                                  const Text(
                                    'كلمة المرور الجديدة',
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
                                    'قم بادخال كلمة المرور الجديدة',
                                    style: TextStyle(
                                      fontFamily: 'Cairo',
                                      fontSize: 12,
                                      color: Colors.black45,
                                      fontWeight: FontWeight.bold,
                                      height: 1.8,
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  /// كلمة المرور
                                  AppTextField(
                                    hint: 'كلمة المرور',
                                    icon: Icons.lock,
                                    isPassword: true,
                                    controller: vm.passwordController,
                                  ),
                                  if (vm.passwordError != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4, right: 8),
                                      child: Text(
                                        vm.passwordError!,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: Colors.red,
                                          fontFamily: 'Tajawal',
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.right,
                                      ),
                                    ),
                                  const SizedBox(height: 12),

                                  /// تأكيد كلمة المرور
                                  AppTextField(
                                    hint: 'تأكيد كلمة المرور',
                                    icon: Icons.lock,
                                    isPassword: true,
                                    controller: vm.confirmPasswordController,
                                  ),
                                  if (vm.confirmPasswordError != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4, right: 8),
                                      child: Text(
                                        vm.confirmPasswordError!,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: Colors.red,
                                          fontFamily: 'Tajawal',
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.right,
                                      ),
                                    ),
                                  const SizedBox(height: 30),

                                  // زر الحفظ
                                  PrimaryButton(
                                    text: 'حفظ',
                                    backgroundColor: isDark?AppColors.darktheme:AppColors.colors_orange,
                                    textColor: Colors.white,
                                    onPressed: () {
                                      vm.validate();
                                      if (vm.isValid) {
                                        print('Password: ${vm.password}');
                                        // TODO: ربط بالـ API لحفظ كلمة المرور
                                      }
                                    },
                                  ),
                                  const SizedBox(height: 12),
                                ],
                              );
                            },
                          ),
                        ),
                      ),

                      // اللوجو فوق الكرت
                      Positioned(
                        top: -130,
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

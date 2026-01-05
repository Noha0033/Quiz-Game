import 'package:flutter/material.dart';
import 'package:game/core/widgets/custom_back_button.dart';
import 'package:game/core/widgets/primary_button.dart';
import 'package:provider/provider.dart';

import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../ViewModel/LoginViewModel.dart';
import '../../../core/widgets/card_container.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final ThemeService _themeService = ThemeService();

  final int otpLength = 4;
  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;

  @override
  void initState() {
    super.initState();
    controllers = List.generate(otpLength, (_) => TextEditingController());
    focusNodes = List.generate(otpLength, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (var controller in controllers) {
      controller.dispose();
    }
    for (var node in focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;
    return ChangeNotifierProvider(
      create: (_) => LoginViewModel(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: isDark ? AppColors.darktheme: Colors.yellow,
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
                          height: 417,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Consumer<LoginViewModel>(
                            builder: (context, vm, _) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  const SizedBox(height: 130),

                                  // العنوان
                                  const Text(
                                    'رمز التحقق',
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
                                    'قم بادخال رمز التحقق الذي تم ارساله إلى رقم الهاتف / البريد الإلكتروني',
                                    style: TextStyle(
                                      fontFamily: 'Cairo',
                                      fontSize: 12,
                                      color: Colors.black45,
                                      fontWeight: FontWeight.bold,
                                      height: 1.8,
                                    ),
                                  ),

                                  const SizedBox(height: 24),

                                  // خانات OTP
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 10),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: List.generate(otpLength, (index) {
                                        return SizedBox(
                                          width: 55,
                                          height: 53,
                                          child: TextField(
                                            controller: controllers[index],
                                            focusNode: focusNodes[index],
                                            textAlign: TextAlign.center,
                                            keyboardType: TextInputType.number,
                                            maxLength: 1,
                                            cursorColor: Colors.black,
                                            style: const TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                            ),
                                            decoration: InputDecoration(
                                              counterText: "",
                                              hintText: "_",
                                              hintStyle: const TextStyle(color: Colors.grey),
                                              filled: true,
                                              fillColor: isDark?AppColors.Container_Color_dark:AppColors.Container_Color,
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(6),
                                                borderSide: BorderSide(
                                                  color: isDark?AppColors.Container_Color_dark:AppColors.Container_Color,
                                                  width: 1.5,
                                                ),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(6),
                                                borderSide: const BorderSide(
                                                  color: AppColors.colors_orange,
                                                  width: 2,
                                                ),
                                              ),
                                            ),
                                            onChanged: (value) {
                                              if (value.isNotEmpty) {
                                                if (index < otpLength - 1) {
                                                  FocusScope.of(context)
                                                      .requestFocus(focusNodes[index + 1]);
                                                } else {
                                                  focusNodes[index].unfocus();
                                                }
                                              } else {
                                                if (index > 0) {
                                                  FocusScope.of(context)
                                                      .requestFocus(focusNodes[index - 1]);
                                                }
                                              }
                                            },
                                          ),
                                        );
                                      }),
                                    ),
                                  ),


                                  const SizedBox(height: 24),

                                  // زر التحقق
                                  PrimaryButton(
                                    text: 'تحقق',
                                    backgroundColor: isDark ? AppColors.darktheme : AppColors.colors_yellow,
                                    textColor: Colors.white,
                                    onPressed: () {
                                      String otp = controllers.map((c) => c.text).join();
                                      print('OTP Entered: $otp'); // يمكن استخدام المتغير حسب الحاجة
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

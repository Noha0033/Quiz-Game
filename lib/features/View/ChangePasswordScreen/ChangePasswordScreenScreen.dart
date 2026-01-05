import 'package:flutter/material.dart';
import 'package:game/core/widgets/card_container.dart';
import 'package:provider/provider.dart';

import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/custom_back_button.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final ThemeService _themeService = ThemeService();

  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
  TextEditingController();

  bool isEditing = true;

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    return Scaffold(
      backgroundColor:
      isDark ? AppColors.darktheme : AppColors.colors_red,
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

            /// الهيدر
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const CustomBackButton(),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 24.0, top: 40),
                    child: Text(
                      "تغيير كلمة المرور",
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            /// الكونتينر الأبيض
            Center(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding:
                  const EdgeInsets.only(top: 20, right: 20, left: 20),
                  child: CardContainer(
                    width: 385,
                    height: 454,
                    child: Padding(
                      padding: const EdgeInsets.only(
                          top: 40, right: 10, left: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 12),

                          /// العنوان
                          const Text(
                            "كلمة المرور الجديدة",
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.bold,
                              color: Colors.black, // ثابت
                            ),
                          ),

                          const SizedBox(height: 8),

                          /// الوصف
                          const Text(
                            "قم بادخال كلمة المرور الجديدة",
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              fontSize: 12,
                              fontFamily: 'Cairo',
                              color: Colors.black87, // ثابت
                            ),
                          ),

                          const SizedBox(height: 30),

                          _buildPasswordField(
                            hintText: "كلمة المرور القديمة",
                            controller: oldPasswordController,
                          ),
                          const SizedBox(height: 20),

                          _buildPasswordField(
                            hintText: "كلمة المرور الجديدة",
                            controller: newPasswordController,
                          ),
                          const SizedBox(height: 20),

                          _buildPasswordField(
                            hintText: "تأكيد كلمة المرور",
                            controller: confirmPasswordController,
                          ),
                          const SizedBox(height: 40),

                          /// زر حفظ
                          ElevatedButton(
                            onPressed: () {
                              // TODO: save password
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                              isDark ? AppColors.darktheme : AppColors.colors_red,
                              shadowColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 25, vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              "حفظ",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontFamily: 'Tajawal',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// حقل كلمة المرور (ألوان ثابتة)
  Widget _buildPasswordField({
    required String hintText,
    required TextEditingController controller,
  }) {
    return SizedBox(
      height: 45,
      child: TextField(
        controller: controller,
        readOnly: !isEditing,
        textAlign: TextAlign.right,
        obscureText: true,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.black, // ثابت
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Colors.black54, // ثابت
            fontSize: 12,
            fontFamily: 'Tajawal',
          ),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          suffixIcon: Icon(
            Icons.lock,
            color: Colors.grey[700], // ثابت
            size: 18,
          ),
        ),
      ),
    );
  }
}

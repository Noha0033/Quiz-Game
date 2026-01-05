import 'package:flutter/material.dart';
import 'package:game/core/widgets/card_container.dart';
import 'package:provider/provider.dart';

import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../Verification/verification_2.dart';

class ChangePhoneScreen extends StatefulWidget {
  const ChangePhoneScreen({super.key});

  @override
  State<ChangePhoneScreen> createState() => _ChangePhoneScreenState();
}

class _ChangePhoneScreenState extends State<ChangePhoneScreen> {
  final ThemeService _themeService = ThemeService();

  final TextEditingController phoneController = TextEditingController();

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
                      "تغيير رقم الهاتف",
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
                            "تغيير رقم الهاتف",
                            textAlign: TextAlign.right,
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
                            "قم بادخال رقم الهاتف الجديد",
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              fontSize: 12,
                              fontFamily: 'Cairo',
                              color: Colors.black87, // ثابت
                            ),
                          ),

                          const SizedBox(height: 24),

                          /// عنوان الحقل
                          const Text(
                            "رقم الهاتف",
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'Tajawal',
                              fontWeight: FontWeight.bold,
                              color: Colors.black87, // ثابت
                            ),
                          ),

                          const SizedBox(height: 4),

                          /// حقل الهاتف
                          _buildPhoneField(
                            hintText: "777 777 777",
                            controller: phoneController,
                          ),

                          const SizedBox(height: 6),

                          /// ملاحظة
                          const Text(
                            "سيتم ارسال رمز تحقق الى رقم الهاتف الجديد المدخل",
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              fontSize: 12,
                              fontFamily: 'Cairo',
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 40),

                          /// زر حفظ
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                  const Verification_2_Screen(),
                                ),
                              );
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

  /// حقل رقم الهاتف (ثابت اللون)
  Widget _buildPhoneField({
    required String hintText,
    required TextEditingController controller,
  }) {
    return SizedBox(
      height: 45,
      child: TextField(
        controller: controller,
        readOnly: !isEditing,
        textAlign: TextAlign.right,
        keyboardType: TextInputType.phone,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.black, // ثابت
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Colors.black54, // ثابت
            fontSize: 16,
            fontFamily: 'Tajawal',
          ),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          suffixIcon: Icon(
            Icons.phone,
            color: Colors.grey[700], // ثابت
            size: 18,
          ),
        ),
      ),
    );
  }
}

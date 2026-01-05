import 'package:flutter/material.dart';
import 'package:game/core/widgets/card_container.dart';
import 'package:provider/provider.dart';

import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/custom_back_button.dart';

class UserInfoScreen extends StatefulWidget {
  const UserInfoScreen({super.key});

  @override
  State<UserInfoScreen> createState() => _UserInfoScreenState();
}

class _UserInfoScreenState extends State<UserInfoScreen> {
  final ThemeService _themeService = ThemeService();

  // Controllers
  final TextEditingController nameController =
  TextEditingController(text: "ياسمين أحمد");
  final TextEditingController emailController =
  TextEditingController(text: "yasmin@example.com");
  final TextEditingController phoneController =
  TextEditingController(text: "+967 712345678");
  final TextEditingController addressController =
  TextEditingController(text: "صنعاء، اليمن");
  final TextEditingController birthDateController =
  TextEditingController(text: "01/01/1995");

  bool isEditing = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    return Scaffold(
      backgroundColor:
      isDark ? AppColors.darktheme: AppColors.colors_red,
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
                    padding:
                    const EdgeInsets.only(right: 24.0, top: 40),
                    child: Text(
                      "معلومات الحساب الشخصي",
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 14,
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
                    height: 650,
                    child: Padding(
                      padding: const EdgeInsets.only(
                          top: 20, right: 10, left: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          /// الصورة
                          Stack(
                            alignment: Alignment.bottomRight,
                            children: [
                              Center(
                                child: Image.asset(
                                  "assets/images/Ellipse.png",
                                  width: 120,
                                  height: 120,
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 90,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey[200],
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    icon: const Icon(Icons.edit,
                                        size: 18,
                                        color: Colors.black),
                                    onPressed: () {},
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 4),

                          /// الاسم
                          const Text(
                            "ياسمين أحمد",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: 'AbdoMaster',
                              color: Colors.black, // ثابت
                            ),
                          ),

                          const SizedBox(height: 4),

                          /// النقاط
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.star,
                                  color: Colors.amber, size: 18),
                              SizedBox(width: 4),
                              Text(
                                "2500",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontFamily: 'Tajawal',
                                  color: Colors.black, // ثابت
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          _buildFieldWithLabel(
                            label: "اسم المستخدم",
                            controller: nameController,
                            icon: Icons.person,
                          ),
                          const SizedBox(height: 12),

                          _buildFieldWithLabel(
                            label: "البريد الإلكتروني",
                            controller: emailController,
                            icon: Icons.email,
                          ),
                          const SizedBox(height: 12),

                          _buildFieldWithLabel(
                            label: "رقم الهاتف",
                            controller: phoneController,
                            icon: Icons.phone,
                          ),
                          const SizedBox(height: 12),

                          _buildFieldWithLabel(
                            label: "تاريخ الميلاد",
                            controller: birthDateController,
                            icon: Icons.calendar_today,
                          ),
                          const SizedBox(height: 35),

                          /// زر تعديل / حفظ
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                isEditing = !isEditing;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                              isDark ? AppColors.darktheme: AppColors.colors_red,
                              shadowColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 25, vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              isEditing ? "حفظ" : "تعديل",
                              style: const TextStyle(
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

  /// حقل + عنوان (ثابت أسود)
  Widget _buildFieldWithLabel({
    required String label,
    required TextEditingController controller,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          textAlign: TextAlign.right,
          style: const TextStyle(
            color: Colors.black, // ثابت
            fontSize: 11,
            fontWeight: FontWeight.bold,
            fontFamily: 'Tajawal',
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 45,
          child: TextField(
            controller: controller,
            readOnly: !isEditing,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black, // ثابت
            ),
            decoration: InputDecoration(
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              suffixIcon: Icon(
                icon,
                color: Colors.grey[700], // ثابت
                size: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

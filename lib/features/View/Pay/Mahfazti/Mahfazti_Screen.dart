import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/helper_service/ThemeService.dart';
import '../../../../core/theme/AppColors.dart';
import '../../../../core/widgets/card_container.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/primary_button.dart';

class MahfaztiWalletScreen extends StatefulWidget {
  const MahfaztiWalletScreen({super.key});

  @override
  State<MahfaztiWalletScreen> createState() => _MahfaztiWalletScreenState();
}

class _MahfaztiWalletScreenState extends State<MahfaztiWalletScreen> {
  final ThemeService _themeService = ThemeService();

  // هنا القيم الافتراضية مؤقتًا
  final String accountNumber = "13240568";
  final String payTo = "تطبيق اللعبة";
  final String amount = " ر.ي\t 2000";

  // اللون الدهني الموحد لكل النصوص
  final Color textColor = const Color(0xFF000000);

  @override
  Widget build(BuildContext context) {
    final isdark = context.watch<ThemeService>().isDark;

    return Scaffold(
      backgroundColor:isdark?AppColors.darktheme: AppColors.colors_yellow,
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
            const Positioned(
              top: 0,
              left: 0,
              child: CustomBackButton(),
            ),

            // محتوى الشاشة
            Center(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.topCenter,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 30, bottom: 110),
                      child: CardContainer(
                        width: 350,
                        height: 487,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 25,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const SizedBox(height: 15),

                            // اللوجو
                            Center(
                              child: Image.asset(
                                "assets/images/download.png",
                                width: 156,
                                height: 140,
                                fit: BoxFit.contain,
                              ),
                            ),

                            const SizedBox(height: 30),

                            // رقم الحساب
                            _infoRow(title: "رقم الحساب", value: accountNumber),

                            const SizedBox(height: 25),

                            // الدفع لـ
                            _infoRow(title: "الدفع ل", value: payTo),

                            const SizedBox(height: 25),

                            // المبلغ
                            _infoRow(title: "المبلغ", value: amount),

                            const SizedBox(height: 45),

                            // زر دفع
                            PrimaryButton(
                              text: 'دفع',
                              backgroundColor: isdark?AppColors.darktheme:AppColors.colors_yellow,
                              textColor: AppColors.white, // لون النص هنا
                              onPressed: () {
                                // هنا تضع عملية الدفع لاحقًا
                                print('تم الدفع: $amount');
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // دالة مساعدة لإنشاء صف معلومات
  Widget _infoRow({required String title, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          value,
          style: TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 16,
            // fontWeight: FontWeight.bold,
            color: textColor, // اللون الدهني
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 16,
            color: textColor, // اللون الدهني
          ),
        ),
      ],
    );
  }
}

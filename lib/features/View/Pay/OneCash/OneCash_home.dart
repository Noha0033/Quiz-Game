import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/helper_service/ThemeService.dart';
import '../../../../core/theme/AppColors.dart';
import '../../../../core/widgets/TextField _Widget.dart';
import '../../../../core/widgets/card_container.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/primary_button.dart';
import 'OneCash_Screen.dart';

class OneCashWalletHome extends StatefulWidget {
  const OneCashWalletHome({super.key});

  @override
  State<OneCashWalletHome> createState() => _OneCashWalletHomeState();
}

class _OneCashWalletHomeState extends State<OneCashWalletHome> {
  final ThemeService _themeService = ThemeService();

  late TextEditingController walletNameController;
  late TextEditingController walletNumberController;

  @override
  void initState() {
    super.initState();
    walletNameController = TextEditingController();
    walletNumberController = TextEditingController();
  }

  @override
  void dispose() {
    walletNameController.dispose();
    walletNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isdark = context.watch<ThemeService>().isDark;

    return Scaffold(
      backgroundColor: isdark ? AppColors.darktheme : AppColors.colors_yellow,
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
                    // الكرت الأبيض
                    Padding(
                      padding: const EdgeInsets.only(top: 30, bottom: 110),
                      child: CardContainer(
                        width: 350,
                        height: 477,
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
                                "assets/images/one_cash.png",
                                width: 156,
                                height: 140,
                                fit: BoxFit.contain,
                              ),
                            ),

                            const SizedBox(height: 30),

                            // حقل الاسم على البطاقة
                            AppTextField(
                              hint: 'الاسم على البطاقة',
                              icon: Icons.credit_card,
                              controller: walletNameController,
                              textColor: isdark ? Colors.white : Colors.black,
                              hintColor: isdark ? Colors.white70 : Colors.black45,
                            ),

                            const SizedBox(height: 12),

                            // حقل رقم البطاقة
                            AppTextField(
                              hint: 'رقم البطاقة',
                              icon: Icons.credit_card,
                              isPassword: true,
                              controller: walletNumberController,
                              keyboardType: TextInputType.number,
                              textColor: isdark ? Colors.white : Colors.black,
                              hintColor: isdark ? Colors.white70 : Colors.black45,
                            ),

                            const SizedBox(height: 24),

                            // زر تسجيل الدخول
                            PrimaryButton(
                              text: 'تسجيل دخول',
                              backgroundColor:
                              isdark ? AppColors.darktheme : AppColors.colors_yellow,
                              textColor: Colors.white,
                              onPressed: () {
                                String walletNumber = walletNumberController.text;
                                if (walletNumber.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('الرجاء إدخال رقم المحفظة'),
                                    ),
                                  );
                                  return;
                                }

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                    const OneCashWalletScreen(),
                                  ),
                                );

                                print('رقم المحفظة: $walletNumber');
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
}

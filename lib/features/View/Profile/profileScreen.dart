import 'package:flutter/material.dart';
import 'package:game/core/widgets/card_container.dart';
import 'package:provider/provider.dart';

import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../ChangePasswordScreen/ChangePasswordScreenScreen.dart';
import '../FAQ/FAQScreen.dart';
import '../change_phone_number/changePhoneNumberScreen.dart';
import '../profileinfopage/ProfileInfoPage_screen.dart';

class Profilescreen extends StatefulWidget {
  const Profilescreen({super.key});

  @override
  State<Profilescreen> createState() => _ProfilescreenState();
}

class _ProfilescreenState extends State<Profilescreen> {
  final ThemeService _themeService = ThemeService();

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    /// عنصر قائمة (نص + أيقونة + سهم)
    Widget buildMenuItem({
      required String text,
      required IconData rightIcon,
      required VoidCallback onTap,
      Color? iconColor,
      Color? textColor,
    }) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(
                Icons.arrow_back_ios,
                size: 14,
                color: Colors.black, // ثابت
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Text(
                    text,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'Tajawal',
                      color: textColor ?? Colors.black, // ثابت
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Icon(
                rightIcon,
                color: iconColor ?? Colors.grey[700],
                size: 20,
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darktheme
          : AppColors.colors_red,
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

            Center(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                ScrollViewKeyboardDismissBehavior.onDrag,
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding:
                  const EdgeInsets.only(top: 20, right: 16, left: 16),
                  child: CardContainer(
                    width: 385,
                    height: 650,
                    child: Column(
                      children: [
                        Image.asset(
                          "assets/images/Ellipse.png",
                          width: 150,
                          height: 150,
                        ),
                        const SizedBox(height: 8),

                        /// الاسم
                        const Text(
                          "ياسمين أحمد",
                          style: TextStyle(
                            fontSize: 16,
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
                                color: Colors.amber, size: 20),
                            Text(
                              " 2500",
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'Tajawal',
                                color: Colors.black, // ثابت
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),
                        Divider(height: 2, color: Colors.grey[300]),
                        const SizedBox(height: 16),

                        buildMenuItem(
                          text: "عرض معلومات الملف الشخصي",
                          rightIcon: Icons.person,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const UserInfoScreen(),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 16),
                        Divider(height: 1, color: Colors.grey[300]),
                        const SizedBox(height: 16),

                        buildMenuItem(
                          text: "تغيير رقم الهاتف",
                          rightIcon: Icons.phone,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ChangePhoneScreen(),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 16),
                        Divider(height: 1, color: Colors.grey[300]),
                        const SizedBox(height: 16),

                        buildMenuItem(
                          text: "تغيير كلمة المرور",
                          rightIcon: Icons.lock,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ChangePasswordScreen(),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 16),
                        Divider(height: 1, color: Colors.grey[300]),
                        const SizedBox(height: 16),

                        buildMenuItem(
                          text: "الأسئلة الشائعة",
                          rightIcon: Icons.help_outline,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => FAQScreen(),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 16),
                        Divider(height: 1, color: Colors.grey[300]),
                        const SizedBox(height: 16),

                        buildMenuItem(
                          text: "تسجيل الخروج",
                          rightIcon: Icons.logout,
                          iconColor: Colors.red,
                          textColor: Colors.red,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                const NextPage(title: "تسجيل الخروج"),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// صفحة تجريبية
class NextPage extends StatelessWidget {
  final String title;
  const NextPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text("أنت في صفحة $title"),
      ),
    );
  }
}

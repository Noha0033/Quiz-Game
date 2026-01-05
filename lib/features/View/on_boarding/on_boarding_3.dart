import 'package:flutter/material.dart';
import 'package:game/main.dart';
import 'package:provider/provider.dart';
import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/card_container.dart';
import '../../../storge/onboarding_storage.dart';
import '../Home/Home_Screen.dart';
import '../Login/Login_Screen.dart';
import '../Pay/payment_page.dart';


class OnBoarding_3 extends StatefulWidget {
  const OnBoarding_3({super.key});

  @override
  State<OnBoarding_3> createState() => _OnBoarding_3State();
}

class _OnBoarding_3State extends State<OnBoarding_3>
    with SingleTickerProviderStateMixin {
  final ThemeService _themeService = ThemeService();

  late final AnimationController _zoomController;
  late final Animation<double> _zoomAnim;

  @override
  void initState() {
    super.initState();

    _zoomController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _zoomAnim = Tween<double>(
      begin: 0.6,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _zoomController,
        curve: Curves.easeOutBack,
      ),
    );

    _zoomController.forward();
  }

  @override
  void dispose() {
    _zoomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    return Scaffold(
      backgroundColor: isDark?AppColors.darktheme: AppColors.colors_yellow,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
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
            const Positioned(
              top: 100,
              left: 0,
              right: 0,
              child: Text(
                "حان وقت الفوز",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Tajawal',
                  color: Colors.white,
                ),
              ),
            ),
            const Center(
              child: CardContainer(
                width: 330,
                height: 260,
              ),
            ),

            /// الصورة الرئيسية مع أنميشن
            ScaleTransition(
              scale: _zoomAnim,
              child: Transform.translate(
                offset: const Offset(0, -36),
                child: Image.asset(
                  "assets/images/image2.png",
                  width: 500,
                  height: 500,
                ),
              ),
            ),

            Positioned(
              top: 540,
              left: 0,
              right: 0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      " ابدا الان وزد من فرصك للفوز بالجوائز\n !الكبرى",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        height: 1.5,
                        color: Colors.white,
                        letterSpacing: 0.80,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  /// زر تسجيل الدخول
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: PrimaryButton(
                      text: "تسجيل الدخول",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),

                  /// زر الدخول كزائر
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: PrimaryButton(
                      text: "الدخول كزائر",
                      onPressed: () {
                        OnBoardingStorage.setSeen();

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MainShell(),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../features/View/splash/splash_transaction_light_mood.dart';
import '../helper_service/ThemeService.dart';

class CustomBackButton extends StatefulWidget {
  /// إذا كانت الشاشة ترحيبية رقم 2، اضبط هذا على true للعودة إلى Splash النهائي
  final bool goToFinalSplash;

  const CustomBackButton({super.key, this.goToFinalSplash = false});

  @override
  State<CustomBackButton> createState() => _CustomBackButtonState();
}

class _CustomBackButtonState extends State<CustomBackButton> {
  final ThemeService _themeService = ThemeService();

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;
    Color iconColor = isDark ? Colors.white : Colors.black;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(left: 15, top: 15),
        child: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: iconColor,
            size: 24,
          ),
          onPressed: () {
            if (widget.goToFinalSplash) {
              // إذا كان الخيار مفعل للترحيبية رقم 2
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const SplashTransactionLightMood(showFinalState: true),
                ),
              );
            } else if (Navigator.canPop(context)) {
              // الرجوع الطبيعي للشاشة السابقة
              Navigator.pop(context);
            } else {
              // إذا لم يكن هناك صفحة سابقة
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const SplashTransactionLightMood(showFinalState: false),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}

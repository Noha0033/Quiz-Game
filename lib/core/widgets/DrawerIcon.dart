import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../helper_service/ThemeService.dart';
import '../theme/AppColors.dart';

class DrawerIcon extends StatelessWidget {
  final double width;
  final double height;

  const DrawerIcon({
    Key? key,
    this.width = 35,
    this.height = 20,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ThemeService themeService = ThemeService();
    final isDark = context.watch<ThemeService>().isDark;
    Color lineColor = isDark ? Colors.white : AppColors.darkText; // اللون حسب الثيم

    // ثلاث شرائط مستديرة مع مسافات
    return SizedBox(
      width: width,
      height: height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _bar(width: width * 0.3, color: lineColor),
          _bar(width: width * 0.4, color: lineColor),
          _bar(width: width * 0.5, color: lineColor),
        ],
      ),
    );
  }

  Widget _bar({required double width, required Color color}) {
    return Align(
      alignment: Alignment.centerRight, // لتبدو من الجهة اليمنى (RTL)
      child: Container(
        width: width,
        height: 5.2,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}

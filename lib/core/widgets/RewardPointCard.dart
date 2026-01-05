import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../features/Model/RewardPointModel.dart';
import '../helper_service/ThemeService.dart';
import '../theme/AppColors.dart';

class RewardPointCard extends StatelessWidget {
  final RewardPointModel model;
  final bool showPointText;

  final double iconSize;
  final double iconTop;
  final double iconRight;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final TextStyle textStyle;
  final double gradientBorderWidth;
  final double containerWidth;
  final double containerHeight;

  const RewardPointCard({
    super.key,
    required this.model,
    this.showPointText = true,
    this.iconSize = 70,
    this.iconTop = -40,  // فوق الكونتينر
    this.iconRight = 10,
    this.borderRadius = 8,
    this.padding = const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
    this.textStyle = const TextStyle(
      fontSize: 16,
      fontFamily: 'Tajawal',
      fontWeight: FontWeight.bold,
      color: Colors.orange,
    ),
    this.gradientBorderWidth = 1,
    this.containerWidth = 100,
    this.containerHeight = 40,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeService _themeService = ThemeService();
    final isDark = context.watch<ThemeService>().isDark;

    return SizedBox(
      width: containerWidth,
      height: containerHeight + iconSize / 2, // مساحة للأيقونة
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 🔹 البطاقة نفسها
          Positioned(
            bottom: 0,
            child: Container(
              width: containerWidth,
              height: containerHeight,
              padding: EdgeInsets.all(gradientBorderWidth),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius),
                gradient: LinearGradient(
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                  colors: [
                    Colors.orange,
                    Colors.orange.withOpacity(0.0),
                  ],
                ),
              ),
              child: Container(
                width: containerWidth,
                height: containerHeight,
                padding: padding,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darktheme : Colors.white,
                  borderRadius: BorderRadius.circular(borderRadius - 2),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  showPointText ? '${model.points} نقطة' : '${model.points}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle,
                ),
              ),
            ),
          ),
          // 🔹 الأيقونة فوق البطاقة ومن الخارج
          Positioned(
            top: iconTop,
            right: iconRight,
            child: Transform.rotate(
              angle: model.rotation,
              child: Image.asset(
                model.iconUrl,
                height: iconSize,
                width: iconSize,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

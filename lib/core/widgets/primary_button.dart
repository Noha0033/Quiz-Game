import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double height;
  final BorderRadiusGeometry borderRadius;
  final Color backgroundColor;
  final Color textColor; // هنا يمكن تمرير لون النص لكل زر
  final TextStyle? textStyle;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.height = 50,
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
    this.backgroundColor = Colors.white,
    this.textColor = Colors.black, // افتراضي أسود
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor, // هذا يؤثر على النص والآيكونات
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius,
          ),
        ),
        child: isLoading
            ? const SizedBox(
          height: 22,
          width: 22,
          child: CircularProgressIndicator(strokeWidth: 2),
        )
            : Text(
          text,
          style: textStyle ??
              TextStyle(
                fontFamily: 'Tajawal',
                fontWeight: FontWeight.bold,

                fontSize: 16,
                color: textColor, // لون النص مرن حسب ما تمرره
              ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class BorderImageButton extends StatelessWidget {
  final String image;
  final VoidCallback? onTap;

  final double width;
  final double height;
  final double radius;
  final Color borderColor;
  final double borderWidth;

  const BorderImageButton({
    super.key,
    required this.image,
    this.onTap,
    this.width = 140,
    this.height = 43,
    this.radius = 8,
    this.borderColor = Colors.black,
    this.borderWidth = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(radius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        splashColor: borderColor.withOpacity(0.15),
        highlightColor: borderColor.withOpacity(0.08),
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: borderColor,
              width: borderWidth,
            ),
          ),
          child: Center(
            child: Image.asset(
              image,

            ),
          ),
        ),
      ),
    );
  }
}

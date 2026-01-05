import 'package:flutter/material.dart';

class CardContainer extends StatelessWidget {
  final double? width;
  final double? height;
  final BorderRadiusGeometry borderRadius;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final List<BoxShadow>? boxShadow;
  final Widget? child;

  const CardContainer({
    super.key,
    this.width,
    this.height,
    this.margin,
    this.boxShadow,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
    this.padding = const EdgeInsets.all(16),
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: borderRadius,
        boxShadow: boxShadow ??
            [
              BoxShadow(
                color: Colors.black.withOpacity(0.50),
                blurRadius: 15,
                offset: const Offset(-4, 4), // 🔥 شادو من أعلى ويسار
              ),
            ],
      ),
      child: child,
    );
  }
}

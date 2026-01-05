import 'package:flutter/material.dart';
import 'AppColors.dart'; // ضع المسار الصحيح إذا كان مختلفًا: مثلاً '../AppColors.dart' أو 'core/theme/AppColors.dart'

/// امتداد على Color ليرجع اللون المناسب حسب الثيم الحالي.
/// استخدام بسيط: AppColors.colors_red.resolved(context)
extension ColorResolver on Color {
  /// يعيد اللون نفسه في الـ light mode، ويعيد [darkReplacement] في الـ dark mode.
  /// إذا لم تستخدم [darkReplacement] سيتم استخدام AppColors.darkBlue افتراضياً.
  Color resolved(BuildContext context, {Color? darkReplacement}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (!isDark) return this;
    return darkReplacement ?? AppColors.darkBlue;
  }
}

/// دالة مساعدة لو رغبت تستعملها بدل الامتداد.
/// مثال: adaptColor(context, lightColor: AppColors.colors_orange)
Color adaptColor(BuildContext context, {required Color lightColor, Color? darkReplacement}) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return isDark ? (darkReplacement ?? AppColors.darkBlue) : lightColor;
}
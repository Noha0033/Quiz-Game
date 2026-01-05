import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../features/ViewModel/INavigationViewModel.dart';
import '../helper_service/ThemeService.dart';
import '../theme/AppColors.dart';

/// ويدجت قابل لإعادة الاستخدام لأسفل الشاشة.
/// - لا يدير التنقل بنفسه، بل يستدعي ViewModel لتغيير الحالة.
/// - يمكن تمرير العناصر من الخارج أو استخدام الافتراضي.
class ReusableBottomNavigation extends StatelessWidget {
  final INavigationViewModel viewModel;
  final List<BottomNavigationBarItem> items;
  final Color selectedItemColor;
  final Color? unselectedItemColor;

  const ReusableBottomNavigation({
    Key? key,
    required this.viewModel,
    this.items = const [
      BottomNavigationBarItem(icon: Icon(Icons.person), label: 'الملف الشخصي'),
      BottomNavigationBarItem(icon: Icon(Icons.leaderboard_sharp), label: 'الفائزون'),
      BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الصفحة الرئيسية'),
    ],
    this.selectedItemColor = AppColors.neutralGray,
    this.unselectedItemColor=Colors.grey,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    return ValueListenableBuilder<int>(
      valueListenable: viewModel.selectedIndex,
      builder: (context, currentIndex, _) {
        return BottomNavigationBar(
          items: items,
          currentIndex: currentIndex,
          selectedItemColor: isDark?AppColors.white:selectedItemColor,
          unselectedItemColor: isDark?Colors.grey[700]:unselectedItemColor,
          onTap: viewModel.setIndex,
        );
      },
    );
  }
}
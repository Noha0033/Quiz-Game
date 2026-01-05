import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../features/View/Login/Login_Screen.dart';
import '../helper_service/ThemeService.dart';
import '../theme/AppColors.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({Key? key}) : super(key: key);

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  final ThemeService _themeService = ThemeService();

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    return Drawer(
      child: Container(
        color: isDark ? AppColors.darktheme : Colors.white,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? [AppColors.darktheme,AppColors.darktheme ]
                        : [AppColors.black, AppColors.black],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                ),
                child: Row(
                  children: [
                    Divider(color: Colors.white,),
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.white24,
                      child: const Icon(Icons.person, color: Colors.white, size: 32),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('مرحبا، ياسمين', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          SizedBox(height: 4),
                          Text('النقاط: 1500', style: TextStyle(color: Colors.white70, fontSize: 13)),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  children: [
                    ListTile(
                      leading: Icon(Icons.home, color: isDark ? Colors.white : AppColors.darkText),
                      title: const Text('الصفحة الرئيسية'),
                      onTap: () => Navigator.of(context).pop(),
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.person_add,
                        color: isDark ? Colors.white : AppColors.darkText,
                      ),
                      title: const Text('تسجيل دخول'),
                      onTap: () {
                        Navigator.of(context).pop(); // يغلق الدrawer أولاً
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(), // واجهة تسجيل الدخول
                          ),
                        );
                      },
                    ),

                    ListTile(
                      leading: Icon(
                        isDark ? Icons.wb_sunny : Icons.nightlight_round,
                        color: isDark ? Colors.white : AppColors.darktheme,
                      ),
                      title: Text(
                        isDark ? 'الوضع الفاتح' : 'الوضع الليلي',
                      ),
                      onTap: () {
                        context.read<ThemeService>().toggleTheme();
                      },
                    ),

                    const Divider(),
                    ListTile(
                      leading: Icon(Icons.logout, color: isDark ? Colors.white : AppColors.darkText),
                      title: const Text('تسجيل الخروج'),
                      onTap: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

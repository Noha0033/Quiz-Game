import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/Podium.dart';
import '../../ViewModel/LeaderboardViewModel.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

final List<String> leaderImages = [
  "assets/images/leaders/Frame 382.png",
  "assets/images/leaders/Frame 382-1.png",
  "assets/images/leaders/Frame 382-2.png",
  "assets/images/leaders/Frame 382-3.png",
  "assets/images/leaders/Frame 382-4.png",
  "assets/images/leaders/Frame 382-5.png",
  "assets/images/leaders/Frame 382-6.png",
  "assets/images/leaders/Frame 382-7.png",
  "assets/images/leaders/Frame 382-8.png",
  "assets/images/leaders/Frame 382-9.png",
];

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  final ThemeService _themeService = ThemeService();

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    final vm = context.watch<LeaderboardViewModel>();

    return Scaffold(
      backgroundColor: isDark ? AppColors.darktheme : AppColors.colors_yellow,
      body: SafeArea(
        bottom: false,
        child: Stack(
          clipBehavior: Clip.none, // مهم للسماح للصور فوق الـContainer بالظهور
          children: [
            /// الخلفية
            Positioned.fill(
              child: Image.asset("assets/images/Frame5.png", fit: BoxFit.cover),
            ),

            /// العنوان
            Positioned(
              top: 6,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const PointsBadge(),
                      Text(
                        'الفائزين',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.white : Colors.black,
                          fontFamily: 'Tajawal',
                        ),
                      ),
                    ],
                  ),

                  Text(
                    'اجب على الاسئلة وكن واحد منهم',
                    style: TextStyle(
                      fontSize: 16,
                      color: isDark ? AppColors.white : Colors.black,
                      fontFamily: 'Tajawal',
                    ),
                  ),
                ],
              ),
            ),

            /// Podium + Glow
            Positioned(
              top: 135,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  // Glow
                  Container(
                    child: Image.asset(
                      "assets/images/image 3.png",
                      width: 428,
                      height: 256,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Podium
                  Podium(topThree: vm.topThree),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 94),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Image.asset("assets/images/Ellipse 2 (1).png")],
                  ),
                  Column(
                    children: [
                      Text("ياسمين أحمد",style: TextStyle(
                        fontSize: 12,
                        fontFamily: 'Tajawal',
                      ),),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Icon(Icons.star, color: isDark?Colors.white:Colors.black, size: 20),
                          Text(
                            " 2500",
                            style: TextStyle(
                              fontSize: 12,
                              fontFamily: 'Tajawal',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  Transform.translate(
                    offset: const Offset(0, -28),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 80, right: 80,top: 2),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Image.asset("assets/images/Ellipse 2.png"),
                    
                              Column(
                                children: [
                                  Text("سارة أحمد",style: TextStyle(
                                    fontSize: 12,
                                    fontFamily: 'Tajawal',
                                  ),),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                    
                                    children: [
                                      Icon(Icons.star, color: isDark?Colors.white:Colors.black, size: 20),
                                      Text(
                                        " 2300",
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontFamily: 'Tajawal',
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                    
                            ],
                          ),
                          Column(
                            children: [
                              Image.asset("assets/images/Ellipse 2 (2).png"),
                              Column(
                                children: [
                                  Text("محمد أحمد",style: TextStyle(
                                    fontSize: 12,
                                    fontFamily: 'Tajawal',
                                  ),),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                    
                                    children: [
                                      Icon(Icons.star, color:isDark?Colors.white:Colors.black, size: 20),
                                      Text(
                                        " 2200",
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontFamily: 'Tajawal',
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                    
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// Container الأبيض القابل للتمرير داخلياً
            Positioned(
              top: 340,
              left: 16,
              right: 16,
              child: Container(
                height:
                    MediaQuery.of(context).size.height -
                    340 -
                    16, // ارتفاع ثابت
                padding: const EdgeInsets.only(top: 24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 12,
                  ),
                  itemCount: leaderImages.length,
                  itemBuilder: (context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        leaderImages[index],
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Badge النقاط
class PointsBadge extends StatefulWidget {
  const PointsBadge({super.key});

  @override
  State<PointsBadge> createState() => _PointsBadgeState();
}

class _PointsBadgeState extends State<PointsBadge> {
  final ThemeService _themeService = ThemeService();

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        /// الإطار المتدرج
        Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            gradient: const LinearGradient(
              colors: [Color(0xFFFF9800), Color(0xFFFFC107)],
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
            ),
          ),
          child: Container(
            width: 115,
            height: 36,
            decoration: BoxDecoration(
              color: isDark ? AppColors.darktheme : Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Padding(
              padding: EdgeInsets.only(left: 30, top: 8),
              child: Text(
                ' نقطة\t2110 ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: AppColors.colors_orange,
                  fontFamily: 'Tajawal',
                ),
              ),
            ),
          ),
        ),

        /// أيقونة بدون خلفية
        Positioned(
          top: -24,
          left: -25,
          child: Image.asset("assets/images/icon3.png", width: 80, height: 80),
        ),
      ],
    );
  }
}

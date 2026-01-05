import 'dart:math';
import 'package:flutter/material.dart';
import 'package:game/core/theme/ColorResolver.dart';
import 'package:game/features/View/Pay/payment_page.dart';
import 'package:provider/provider.dart';
import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/card_container.dart';
import '../../../storge/onboarding_storage.dart';
import '../Home/Home_Screen.dart';
import '../on_boarding/on_boarding_2.dart';

enum Role { top, middle, bottom }

class SplashTransactionLightMood extends StatefulWidget {
  final bool showFinalState; // لتحديد الوضع النهائي
  const SplashTransactionLightMood({super.key, this.showFinalState = false});


  @override
  State<SplashTransactionLightMood> createState() =>
      _SplashTransactionLightMoodState();
}

class _SplashTransactionLightMoodState extends State<SplashTransactionLightMood>

    with TickerProviderStateMixin {
  final ThemeService _themeService = ThemeService();

  late final AnimationController _fanController;
  late final AnimationController _finalController;
  late final AnimationController _zoomController;
  late final AnimationController _transitionController;

  late final Animation<double> _fanAnim;
  late final Animation<double> _finalAnim;
  late final Animation<double> _zoomAnim;
  late final Animation<double> _whiteBgAnim;

  bool _showGroup6 = false;
  bool _showNewImage = false;
  bool _hideThreeImages = false;
  bool _showTransition = false;

  // لاحظ: قمت بتبديل الأدوار هنا بحيث:
  // - Role.top الآن يستخدم صورة الـ "آخر" التي كانت أسفل سابقاً
  // - Role.bottom الآن يستخدم صورة الـ "أعلى" التي كانت أعلى سابقاً
  // هذا ينعكس أيضاً في المواضع والزوايا النهائية لتطابق الصورة المرجعية.
  final Map<Role, Offset> _finalOffset = {
    // القيم مضبوطة لتكوين تكديس مائل كما في الصورة المرفقة
    Role.top: const Offset(-45, -45),   // أعلى بطاقة (تكون ظاهريًا فوق لكن مائلة لليسار وأعلى)
    Role.middle: const Offset(0, -6),    // بطاقة الوسط قريبة من المركز بميل طفيف
    Role.bottom: const Offset(45, 45),   // أسفل البطاقة تسقط لليمين وللأسفل
  };

  final Map<Role, double> _finalAngleDeg = {
    // زوايا نهائية بالدرجات (سالبة = دوران بعكس عقارب الساعة)
    Role.top: 8,    // منحنى قوي يساراً للأعلى
    Role.middle: 0,  // ميل طفيف للوسيط
    Role.bottom: 10,  // ميل واضح لليمين للأسفل
  };

  // z order: lower value drawn first (bottom-most)
  int _zIndexForRole(Role r) {
    switch (r) {
      case Role.top:
        return 0;
      // يرسم أولاً (خلف)
      case Role.middle:
        return 1;
      case Role.bottom:
        return 2;
     // يرسم أخيراً (أمام)
    }
  }

  @override
  void initState() {
    super.initState();

    _fanController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _fanAnim =
        CurvedAnimation(parent: _fanController, curve: Curves.elasticOut);

    _finalController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _finalAnim =
        CurvedAnimation(parent: _finalController, curve: Curves.easeInOut);

    _zoomController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _zoomAnim = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _zoomController, curve: Curves.easeOut),
    );

    _transitionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _whiteBgAnim =
        CurvedAnimation(parent: _transitionController, curve: Curves.easeInOut);

    if (widget.showFinalState) {
      // إظهار الحالة النهائية مباشرة
      _hideThreeImages = true;
      _showNewImage = true;
      _showTransition = true;
      _zoomController.value = 1.0;
      _transitionController.value = 1.0;
      _showGroup6 = true;
      return;
    }

    // تشغيل الانميشن العادي
    Future.delayed(const Duration(seconds: 1), () {
      _fanController.forward().then((_) {
        setState(() => _showGroup6 = true);
        _finalController.forward().then((_) {
          Future.delayed(const Duration(milliseconds: 500), () {
            setState(() {
              _hideThreeImages = true;
              _showNewImage = true;
              _showTransition = true;
            });
            _zoomController.forward();
            _transitionController.forward();
          });
        });
      });
    });
  }

  @override
  void dispose() {
    _fanController.dispose();
    _finalController.dispose();
    _zoomController.dispose();
    _transitionController.dispose();
    super.dispose();
  }

  double deg(double d) => d * pi / 180;

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;
    // تم تبديل الأصول المرتبطة بالأدوار: (بدلت الادوار كما طلبت)
    // - Role.top الآن يعرض الصورة التي كانت بالأصل أسفل (unnamed__1.png)
    // - Role.middle يبقى unnamed2.png
    // - Role.bottom الآن يعرض الصورة التي كانت بالأصل أعلى (unnamed3.png)
    final Map<Role, String> assetsByRole = {
      Role.top: "assets/images/unnamed3.png",
      Role.middle: "assets/images/unnamed2.png",
      Role.bottom: "assets/images/unnamed__1.png",
    };

    return Scaffold(
      backgroundColor: isDark ? AppColors.darktheme : AppColors.colors_red,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // الخلفية
            SizedBox.expand(
              child: Image.asset(
                "assets/images/Frame5.png",
                fit: BoxFit.cover,
              ),
            ),

            // الصور الثلاث تظهر فقط إذا لم تُخفَ
            if (!_hideThreeImages)
              AnimatedBuilder(
                animation: _fanAnim,
                builder: (context, child) {
                  final t = _fanAnim.value;

                  // ترتيب الرسم بحيث الرسم لا يعتمد على ترتيب القائمة، بل على الـ zIndex
                  final rolesOrdered = Role.values.toList()
                    ..sort((a, b) =>
                        _zIndexForRole(a).compareTo(_zIndexForRole(b)));

                  final children = rolesOrdered.map((role) {
                    final asset = assetsByRole[role]!;
                    final finalOffset = _finalOffset[role]!;
                    final finalAngle = _finalAngleDeg[role]!;

                    // زاوية التحريك: عند الوسط نضيف اهتزاز خفيف يتلاشى عند النهاية
                    double angleRad;
                    if (role == Role.middle) {
                      final double wobble = deg(8) * sin(t * pi * 4) * (1 - t);
                      angleRad = deg(finalAngle) * t + wobble;
                    } else {
                      angleRad = deg(finalAngle) * t;
                    }

                    // موضع ينتقل من المركز إلى finalOffset
                    final currentOffset = Offset.lerp(Offset.zero, finalOffset, t)!;

                    return Transform.translate(
                      offset: currentOffset,
                      child: Transform.rotate(
                        angle: angleRad,
                        child: Image.asset(
                          asset,
                          width: 350,
                          height: 350,
                          fit: BoxFit.contain,
                        ),
                      ),
                    );
                  }).toList();

                  return Stack(
                    alignment: Alignment.center,
                    children: children,
                  );
                },
              ),

            // ظهور Group6
            if (_showGroup6 && !_hideThreeImages)
              Center(
                child: Transform.translate(
                  offset: const Offset(0, 120),
                  child: Image.asset(
                    "assets/images/Group6.png",
                    width: 330,
                    height: 330,
                  ),
                ),
              ),

            // الكونتينر الأبيض خلف الصورة الجديدة
            if (_showNewImage)
              FadeTransition(
                opacity: _whiteBgAnim,
                child: const Center(
                  child: CardContainer(
                    width: 330,
                    height: 260,
                  ),
                ),
              ),

            // ظهور الصورة الجديدة مع تكبير سريع
            if (_showNewImage)
              ScaleTransition(
                scale: _zoomAnim,
                child: Transform.translate(
                  offset: const Offset(0, -36), // سالب يرفع الصورة للأعلى، عدلي الرقم حسب الحاجة
                  child: Image.asset(
                    "assets/images/Group1.png",
                    width: 500,
                    height: 500,
                  ),
                ),
              ),

            // النصوص والزر
            if (_showTransition)
              FadeTransition(
                opacity: _whiteBgAnim,
                child: Stack(
                  children: [
                    // النص أعلى الشاشة
                    const Positioned(
                      top: 100,
                      left: 0,
                      right: 0,
                      child: Text(
                        "انطلق في اللعب",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Tajawal',
                          color: Colors.white,
                        ),
                      ),
                    ),

                    // باقي النصوص والزر أسفل الصورة الجديدة
                    Positioned(
                      top: 550, // يمكن تعديل حسب حجم الصورة ومكانها
                      left: 0,
                      right: 0,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: const Text(
                              "الفرصة بين يديك! اشترِ كوبوناتك لتفتح الباب \n"
                                  "أمام الأسئلة، وتحكم في مصيرك! كل إجابة"
                                  "\n !صحيحة تزيد من فرصتك في الفوز",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                                height: 1.5,
                                color: Colors.white,
                                letterSpacing: 0.03 * 18,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 40),
                            child: PrimaryButton(
                              text: "التالي",
                              onPressed: () {
                                final bool seen = OnBoardingStorage.isSeen();

                                if (!seen) {
                                  // أول مرة
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const OnBoarding_2(),
                                    ),
                                  );
                                } else {
                                  // سبق وشافها
                                  Navigator.pushReplacementNamed(context, '/main');

                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
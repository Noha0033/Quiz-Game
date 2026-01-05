import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/DrawerIcon.dart';

import '../../../core/widgets/RewardPointsRowExample.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../ViewModel/HomeViewModel.dart';
import '../Pay/payment_page.dart';
import '../Questions/QuizPage.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ThemeService _themeService = ThemeService();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    final vm = Provider.of<HomeViewModel>(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: isDark?AppColors.darktheme:AppColors.white,
        key: _scaffoldKey,
        drawer: const AppDrawer(),
        drawerEnableOpenDragGesture: true,
        body: Stack(
          children: [
            // المحتوى القابل للتمرير
            Positioned.fill(
              child: Column(
                children: [
                  const SizedBox(height: 197), // ارتفاع الهيدر تقريباً
                  Expanded(
                    child:
                    // vm.loading
                    //     ? const Center(child: CircularProgressIndicator())
                    //     :
                    SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8), // مسافة جانبية
                            child: Container(
                              height: 110, // ارتفاع الكونتينر الخارجي
                              decoration: const BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 12,
                                    offset: Offset(0, 9),
                                  ),
                                ],
                                borderRadius: BorderRadius.vertical(bottom: Radius.circular(8)),
                              ),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  // الكونتينر الداخلي الأحمر
                                  Positioned.fill(
                                    child: Container(
                                      margin: const EdgeInsets.symmetric(horizontal: 4), // مسافة داخلية جانبية
                                      decoration: BoxDecoration(
                                        color: AppColors.colors_red,
                                        borderRadius: BorderRadius.circular(8),
                                        boxShadow: [
                                          BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6),
                                        ],
                                      ),
                                      alignment: Alignment.center,
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center, // في الوسط عموديًا
                                        crossAxisAlignment: CrossAxisAlignment.center, // في الوسط أفقيًا
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          // النص الرئيسي
                                          Text(
                                            'تبقى على السحب',
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 20,
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Tajawal',
                                            ),
                                          ),
                                          const SizedBox(height: 6), // مسافة بين النص والعداد
                                          // العدّاد
                                          Text(
                                            vm.countdownText.isEmpty ? 'جارٍ التحميل...' : vm.countdownText,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'AbdoMaster',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  // الصورة فوق الكونتينر
                                  Positioned(
                                    left: -30,
                                    top: -50,
                                    child: Transform.rotate(
                                      angle: -0.1,
                                      child: Image.asset(
                                        'assets/images/frame11.png',
                                        width: 170,
                                        height: 170,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 25), // مسافة بين النص والعداد

                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: const Text('شراء كروت',
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                fontFamily: 'Tajawal')),
                          ),
                          const SizedBox(height: 5),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [

                                // البطاقة الأولى
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (_) => BuyCardScreen()),
                                    );
                                  },
                                  child: Container(
                                    width: 180,
                                    height: 150,
                                    margin: const EdgeInsets.only(right: 6),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      image: const DecorationImage(
                                        image: AssetImage('assets/images/Subtract.png'),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 20),
                                      child: Column(
                                        children: [
                                          Center(
                                            child: Text(
                                              '500ري',
                                              style: TextStyle(
                                                fontSize: 28,
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'AbdoMaster',
                                                shadows: [
                                                  BoxShadow(
                                                    color: Colors.black26,
                                                    blurRadius: 4,
                                                    offset: Offset(0, 6),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 4,),
                                          Center(
                                            child: Text(
                                              'اشتري كرت بقيمة\n 500ري واحصل على 50\n نقطة ',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.white,
                                                fontFamily: 'Cairo',
                                                letterSpacing: 0.3,
                                                height: 1.4,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                // البطاقة الثانية بنفس الشكل
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (_) => BuyCardScreen()),
                                    );
                                  },
                                  child: Container(
                                    width: 180,
                                    height: 150,
                                    margin: const EdgeInsets.only(right: 12),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      image: const DecorationImage(
                                        image: AssetImage('assets/images/Subtract (1).png'),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 20),
                                      child: Column(
                                        children: [
                                          Center(
                                            child: Text(
                                              '250 ري',
                                              style: TextStyle(
                                                fontSize: 28,
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'AbdoMaster',
                                                shadows: [
                                                  BoxShadow(
                                                    color: Colors.black26,
                                                    blurRadius: 4,
                                                    offset: Offset(0, 6),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 4,),
                                          Center(
                                            child: Text(
                                              'اشتري كرت بقيمة\n 250ري واحصل على 25 \nنقطة  ',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.white,
                                                fontFamily: 'Cairo',
                                                letterSpacing: 0.3,
                                                height: 1.4,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 8,),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (_) => BuyCardScreen()),
                                    );
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8), // كل الزوايا متساوية
                                    child: Container(
                                      width: 374,
                                      height: 140,
                                      margin: const EdgeInsets.only(right: 6),
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage('assets/images/Subtract (2).png'),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 20),
                                        child: Column(
                                          children: [
                                            Center(
                                              child: Text(
                                                '1000 ري',
                                                style: TextStyle(
                                                  fontSize: 32,
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: 'AbdoMaster',
                                                  shadows: [
                                                    BoxShadow(
                                                      color: Colors.black26,
                                                      blurRadius: 4,
                                                      offset: Offset(0, 6),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Center(
                                              child: Text(
                                                'اشتري كرت بقيمة 1000 ريال يمني واحصل على \n100 نقطة',
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.white,
                                                  fontFamily: 'Cairo',
                                                  letterSpacing: 0.3,
                                                  height: 1.4,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 25),


                          Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: const Text('الأسئلة',
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Tajawal')),
                          ),
                          const SizedBox(height: 4),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8), // مسافة جانبية
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => QuizPage()), // استبدل SecondScreen بالواجهة المطلوبة
                                );
                              },
                              child: Container(
                                width: double.infinity,  // عرض كامل
                                height: 135,             // ارتفاع أكبر
                                decoration: const BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black26,
                                      blurRadius: 12,
                                      offset: Offset(0, 9),
                                    ),
                                  ],
                                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(8)), // زوايا أكبر
                                ),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    // الكونتينر الداخلي
                                    Positioned.fill(
                                      child: Container(
                                        margin: const EdgeInsets.symmetric(horizontal: 4),
                                        decoration: BoxDecoration(
                                          color: AppColors.colors_red,
                                          borderRadius: BorderRadius.circular(12),
                                          boxShadow: [
                                            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 20,right: 16),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'أسئلة تجريبية',
                                            style: TextStyle(
                                              fontSize: 24,
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Tajawal',
                                              shadows: [
                                                BoxShadow(
                                                  color: Colors.black26,
                                                  blurRadius: 4,
                                                  offset: Offset(0, 6),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(height: 4,),
                                          Text(
                                            'قم بتجربة الاجاية على الاسئلة وتمرن \nيتحسن من قدرة وفوز بالأسئلة المدفوعة',

                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.white,
                                              fontFamily: 'Tajawal',
                                              letterSpacing: 0.3,
                                              height: 1.4,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // الصورة فوق الكونتينر ومن الخارج
                                    Positioned(
                                      left: -50,
                                      top: -70,
                                      child: Transform.rotate(
                                        angle: -0.1,
                                        child: Image.asset(
                                          'assets/images/frame2.png',
                                          width: 200,  // تكبير الصورة
                                          height: 200,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 25),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8), // مسافة جانبية
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => BuyCardScreen()), // استبدل SecondScreen بالواجهة المطلوبة
                                );
                              },
                              child: Container(
                                width: double.infinity,  // عرض كامل
                                height: 135,             // ارتفاع أكبر
                                decoration: const BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black26,
                                      blurRadius: 12,
                                      offset: Offset(0, 9),
                                    ),
                                  ],
                                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(8)), // زوايا أكبر
                                ),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    // الكونتينر الداخلي
                                    Positioned.fill(
                                      child: Container(
                                        margin: const EdgeInsets.symmetric(horizontal: 4),
                                        decoration: BoxDecoration(
                                          color: AppColors.colors_orange,
                                          borderRadius: BorderRadius.circular(12),
                                          boxShadow: [
                                            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 20,right: 16),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'أسئلة مدفوعة',
                                            style: TextStyle(
                                              fontSize: 24,
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Tajawal',
                                              shadows: [
                                                BoxShadow(
                                                  color: Colors.black26,
                                                  blurRadius: 4,
                                                  offset: Offset(0, 6),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(height: 4,),
                                          Text(
                                            'قم بتجربة الاجابة على الاسئة وارفع\nمن فرص فوزك بالكثير من الجوائز القيمة',

                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.white,
                                              fontFamily: 'Tajawal',
                                              letterSpacing: 0.3,
                                              height: 1.4,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // الصورة فوق الكونتينر ومن الخارج
                                    Positioned(
                                      left: -40,
                                      top: -45,
                                      child: Transform.rotate(
                                        angle: -0.1,
                                        child: Image.asset(
                                          'assets/images/frame11.png',
                                          width: 180,  // تكبير الصورة
                                          height: 180,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),
                          // QuestionCard(
                          //   title: 'أسئلة مدفوعة',
                          //   description:
                          //   'قم بتجربة الإجابة على الأسئلة وارفع من فرص فوزك بالكثير من الجوائز القيمة',
                          //   color: AppColors.accentOrange,
                          //   onTap: () {},
                          // ),
                          // const SizedBox(height: 80),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // الهيدر الثابت
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                decoration:  BoxDecoration(
                  color:  isDark?AppColors.darktheme:AppColors.white,
                  boxShadow: [
                    // BoxShadow(
                    //     color: Colors.black12, blurRadius: 2, offset: Offset(0, 1
                    // ))
                  ],
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
                ),
                child: SafeArea(
                  child: Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 10,),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // أيقونات أعلى اليمين
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            IconButton(
                              icon: const DrawerIcon(),
                              onPressed: () =>
                                  _scaffoldKey.currentState?.openDrawer(),
                            ),

                            IconButton(
                              icon:  Icon(Icons.notifications,
                                  color: isDark?AppColors.white:AppColors.darkText),
                              onPressed: () {},
                            ),
                          ],
                        ),


                        Padding(
                          padding: const EdgeInsets.only(right: 25),
                          child:  Text(

                            'مرحبا، ياسمين',
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: isDark?AppColors.white:AppColors.darkText,
                                fontFamily: 'Tajawal'),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(right: 25),
                          child:  Text(
                            'ابدأ الآن وزد من فرصك للفوز بالجوائز الكبرى!',
                            style: TextStyle(
                                fontSize: 16,
                                color: isDark?AppColors.white:AppColors.darkText,
                                fontFamily: 'Tajawal'),
                          ),
                        ),


                        // الصور موزعة بالتساوي

                        RewardPointsRowExample(),



SizedBox(height: 4,)
                        // بطاقة العدّ التنازلي
                        // داخل Column الهيدر






                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:game/core/theme/AppColors.dart';
import 'package:provider/provider.dart';
import '../../../core/helper_service/ThemeService.dart';
import '../../../core/widgets/AnswerButton.dart';
import '../../../core/widgets/card_container.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../../ViewModel/QuizViewModel.dart';

import 'ResultPage.dart';
import 'WinPage.dart';


class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final ThemeService _themeService = ThemeService();

  // -1 يعني لم يختار شيء بعد
  int _selectedIndex = -1;
  bool _showingAnswer = false; // هل نعرض نتائج الاختيار (تلوين) الآن
  bool _buttonsEnabled = true;

  // مدة الانتظار قبل الانتقال (ملّي ثانية)
  static const int _delayMs = 900;

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    final vm = Provider.of<QuizViewModel>(context);
    final q = vm.currentQuestion;

    return Directionality(
      textDirection: TextDirection.ltr, // واجهة عربية
      child: Scaffold(
        backgroundColor: isDark?AppColors.darktheme:AppColors.colors_orange,
        body: SafeArea(
          child: Stack(
            children: [
          // الخلفية
          SizedBox.expand(
          child: Image.asset(
            "assets/images/Frame5.png",
            fit: BoxFit.cover,
          ),
        ),
              const Positioned(
                top: 0,
                left: 0,
                child: CustomBackButton(),
              ),

         Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // header (سهم رجوع بسيط)

            const SizedBox(height: 8),
            // السؤال داخل بطاقة بيضاء
            Padding(
              padding: const EdgeInsets.only(left: 30,top: 70,right: 30),
              child: CardContainer(

                height: 287,
                width: 336,
                borderRadius: BorderRadius.circular(12),

                child: Column(
                  children: [
                    const SizedBox(height: 30),

                    Text('سؤال ${vm.currentIndex + 1}',
                        style: const TextStyle(fontSize: 20, color: Colors.black54,fontFamily: 'Tajawal')),
                    const SizedBox(height: 35),
                    Text(
                      q.question,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold,fontFamily: 'Tajawal',
                          color: AppColors.black
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),
            // خيارات
            Expanded(

              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 28),
                child: ListView.separated(

                  itemCount: q.options.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, idx) {

                    // حدد لون الزر اعتمادًا على حالة التلوين
                    Color bg = Colors.white;
                    Color textColor = Colors.black;

                    if (_showingAnswer) {
                      final correctIdx = q.correctIndex;
                      if (idx == correctIdx) {
                        bg = Colors.green;
                        textColor = Colors.white;
                      } else if (idx == _selectedIndex && _selectedIndex != correctIdx) {
                        // هذا اختيار المستخدم الخاطئ
                        bg = Colors.red;
                        textColor = Colors.white;
                      } else {
                        bg = Colors.white;
                        textColor = Colors.black;
                      }
                    } else {
                      // لم يتم الاختيار بعد أو العرض مستقل
                      bg = Colors.white;
                      textColor = Colors.black;
                    }

                    return AnswerButton(
                      text: q.options[idx],
                      enabled: _buttonsEnabled && !_showingAnswer,
                      onTap: () => _onSelect(idx),
                      backgroundColor: bg,
                      textColor: textColor,
                    );
                  },
                ),
              ),
            ),
            // مؤشر التقدم
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: LinearProgressIndicator(
                value: (vm.currentIndex + 1) / vm.totalQuestions,
                backgroundColor: Colors.white54,
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                minHeight: 8,
              ),
            ),
          ],
        ),
               ])) ),
              );
  }

  void _onSelect(int selectedIndex) {
    if (_showingAnswer || !_buttonsEnabled) return;

    setState(() {
      _selectedIndex = selectedIndex;
      _showingAnswer = true;
      _buttonsEnabled = false;
    });

    final vm = Provider.of<QuizViewModel>(context, listen: false);

    // تحقق من الإجابة وتحديث score أو الأخطاء
    if (vm.isAnswerCorrect(selectedIndex)) {
      vm.submitAnswer(selectedIndex);
// زيادة النقاط للإجابات الصحيحة
    } else {
      vm.markMistake();
    }

    // بعد تأخير ثانيتين، ننتقل للسؤال التالي أو لواجهة النتيجة
    Future.delayed(const Duration(milliseconds: _delayMs), () {
      if (!mounted) return;

      if (vm.isLastQuestion()) {
        // نهاية جميع الأسئلة -> تحديد الفوز أو الخسارة
        final points = vm.score; // عدد الإجابات الصحيحة
        final total = vm.totalQuestions;

        if (points >= (total / 2)) {
          // فوز
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => WinPage(
                points: points,
              ),
            ),
          );
        } else {
          // خسارة
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => ResultPage(
                points: points,
              ),
            ),
          );
        }
      } else {
        // الانتقال للسؤال التالي
        vm.advanceToNext();
        setState(() {
          _selectedIndex = -1;
          _showingAnswer = false;
          _buttonsEnabled = true;
        });
      }
    });
  }
}
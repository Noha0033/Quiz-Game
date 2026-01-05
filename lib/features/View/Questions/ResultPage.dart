import 'package:flutter/material.dart';
import 'package:game/core/widgets/card_container.dart';
import 'package:game/features/View/Home/Home_Screen.dart';
import 'package:provider/provider.dart';
import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../main.dart' show MainShell;
import '../../Model/QuestionModels.dart';
import '../../ViewModel/QuizViewModel.dart';

class ResultPage extends StatefulWidget {
  final Question? question;
  final int? selectedIndex;
  final int points;


  const ResultPage({super.key, this.question, this.selectedIndex,required this.points});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  final ThemeService _themeService = ThemeService();

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;


  final vm = Provider.of<QuizViewModel>(context, listen: false);
    final q = widget.question ?? vm.currentQuestion;
    final sel = widget.selectedIndex ?? 0;
    final correct = q.correctIndex;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: isDark?AppColors.darktheme:AppColors.colors_red,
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
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 34),
                child: Center(
                  child: CardContainer(
                    height: 546,
                    width: 336,
                    padding: const EdgeInsets.only(top: 40),
                    child: Column(
                      children: [
                        const Text(
                          "لقد خسرت !",
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                              color: AppColors.black

                          ),
                        ),
                        const Text(
                          "حظا اوفر مرة اخرى ",
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 28,
                              color: AppColors.black

                          ),
                        ),


                        const SizedBox(height: 40),
                        Image.asset(
                          "assets/images/frame22.png",
                          width: 159,
                          height: 159,
                        ),
                        Text(
                          "عدد النقاط: ${widget.points}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Tajawal',
                            fontSize: 32,
                            color: AppColors.colors_red,
                          ),
                        ),
                        const SizedBox(height: 40),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: PrimaryButton(
                            backgroundColor: isDark ? AppColors.darktheme : AppColors.colors_red,
                            text: "التالي",
                            textColor: Colors.white,
                            onPressed: () {
                              final vm = Provider.of<QuizViewModel>(context, listen: false);
                              vm.reset();

                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MainShell(),
                                ),
                              );
                            },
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
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:game/core/widgets/card_container.dart';
import 'package:provider/provider.dart';

import '../../../core/helper_service/ThemeService.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/custom_back_button.dart';

class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  final List<FAQItem> _faqItems = [
    FAQItem(
      question: "ماهي اللعبة ؟",
      answer:
      "اللعبة عبارة عن تحديات يومية حيث يمكنك جمع نقاط والتأهل للسحب على جوائز نقدية وهدايا قيمة. الهدف هو تطوير مهاراتك والحصول على مكافآت ممتعة.",
    ),
    FAQItem(
      question: "كيف يمكنني لعب اللعبة ؟",
      answer:
      "يمكنك البدء بالضغط على زر 'ابدأ اللعبة' واتباع التعليمات خطوة بخطوة. كل مستوى يحتوي على تحديات مختلفة تتطلب التركيز والسرعة.",
    ),
    FAQItem(
      question: "كيف ادخل في السحب ؟",
      answer:
      "للدخول في السحب، يجب أن تكون قد جمعت عددًا معينًا من النقاط. بعد ذلك يمكنك تحويل النقاط إلى تذاكر السحب عبر صفحة السحب داخل التطبيق.",
    ),
    FAQItem(
      question: "ماهي الجوائز ؟",
      answer:
      "الجوائز تشمل أموال نقدية مباشرة، نقاط إضافية لزيادة فرصك، وهدايا حصرية حسب المناسبات والمواسم.",
    ),
    FAQItem(
      question: "كيف اشحن نقاط اللعبة ؟",
      answer:
      "يمكنك شحن النقاط من خلال خيارات الدفع المتاحة داخل التطبيق مثل البطاقات البنكية أو المحافظ الرقمية.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeService>().isDark;

    return Scaffold(
      backgroundColor:
      isDark ? AppColors.darktheme : AppColors.colors_red,
      body: Stack(
        children: [
          /// الخلفية
          SizedBox.expand(
            child: Image.asset(
              "assets/images/Frame5.png",
              fit: BoxFit.cover,
            ),
          ),

          const CustomBackButton(),

          /// الهيدر
          Padding(
            padding: const EdgeInsets.only(top: 50, right: 20),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "الأسئلة الشائعة",
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// الكونتينر الأبيض
          Positioned(
            top: 133,
            left: 21,
            right: 21,
            child: CardContainer(
              width: 348,
              height: 573,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: _faqItems.length,
                  separatorBuilder: (_, __) =>
                  const SizedBox(height: 24),
                  itemBuilder: (context, index) =>
                      FAQTile(item: _faqItems[index]),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FAQItem {
  final String question;
  final String answer;
  bool isExpanded;

  FAQItem({
    required this.question,
    required this.answer,
    this.isExpanded = false,
  });
}

class FAQTile extends StatefulWidget {
  final FAQItem item;

  const FAQTile({super.key, required this.item});

  @override
  State<FAQTile> createState() => _FAQTileState();
}

class _FAQTileState extends State<FAQTile> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              widget.item.isExpanded = !widget.item.isExpanded;
            });
          },
          child: Container(
            width: double.infinity,
            padding:
            const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey[100], // ثابت
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Transform.rotate(
                  angle: widget.item.isExpanded ? 3.1416 : 0,
                  child: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.red, // ثابت
                  ),
                ),
                Expanded(
                  child: Text(
                    widget.item.question,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black, // ثابت
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        if (widget.item.isExpanded)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              widget.item.answer,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 14,
                color: Colors.black87, // ثابت
              ),
            ),
          ),
      ],
    );
  }
}

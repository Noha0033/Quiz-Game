import '../Model/QuestionModels.dart';

// Repository: مسؤولية واحدة فقط لإعطاء الأسئلة (قابل للتغيير أو جلب من API لاحقًا)
class QuestionRepository {
  List<Question> loadQuestions() {
    return [
      Question(
        question: 'ماهي اكبر دولة في العالم من حيث المساحة؟',
        options: ['الصين', 'روسيا', 'الولايات المتحدة', 'كندا'],
        correctIndex: 1,
      ),
      Question(
        question: 'ما هو أسرع حيوان بري؟',
        options: ['الفهد', 'الظبي', 'الحصان', 'الكلب'],
        correctIndex: 0,
      ),
      Question(
        question: 'ما عاصمة مصر؟',
        options: ['القاهرة', 'الرباط', 'الرياض', 'دمشق'],
        correctIndex: 0,
      ),
      Question(
        question: 'كم عدد أيام السنة الكبيسة؟',
        options: ['364', '365', '366', '367'],
        correctIndex: 2,
      ),
      Question(
        question: 'ما هو الكوكب المعروف بالكوكب الأحمر؟',
        options: ['المريخ', 'الزهرة', 'المشتري', 'زحل'],
        correctIndex: 0,
      ),
      // Question(
      //   question: 'ما لغة البرمجة التي تستخدم عادة لتطوير iOS (قديمة)؟',
      //   options: ['Kotlin', 'Swift', 'Objective-C', 'Dart'],
      //   correctIndex: 2,
      // ),
      // Question(
      //   question: 'ما هي أكبر محيطات العالم؟',
      //   options: ['المحيط الأطلسي', 'المحيط الهادئ', 'المحيط الهندي', 'المحيط المتجمد الشمالي'],
      //   correctIndex: 1,
      // ),
      // Question(
      //   question: 'من هو مؤلف رواية "الحرب والسلام"؟',
      //   options: ['تولستوي', 'دوستويفسكي', 'شكسبير', 'هرتزوغ'],
      //   correctIndex: 0,
      // ),
      // Question(
      //   question: 'أي من هذه العناصر غاز في الظروف العادية؟',
      //   options: ['الحديد', 'الهيدروجين', 'الذهب', 'الفضة'],
      //   correctIndex: 1,
      // ),
      // Question(
      //   question: 'ما هي أكبر قارة من حيث عدد الدول؟',
      //   options: ['آسيا', 'إفريقيا', 'أوروبا', 'أمريكا الشمالية'],
      //   correctIndex: 1,
      // ),
    ];
  }
}
import 'package:flutter/material.dart';
import '../Model/QuestionModels.dart';

import '../reposittories/QuestionRepository.dart';

// ViewModel: مسؤول عن حالة اللعبة وتطبيق قواعد اللعبة (MVVM)
class QuizViewModel extends ChangeNotifier {
  final QuestionRepository _repository;

  late final List<Question> _questions;
  int _currentIndex = 0;
  int _score = 0; // عدد الإجابات الصحيحة

  bool _hasMistake = false;

  QuizViewModel(this._repository) {
    _questions = _repository.loadQuestions();
  }

  List<Question> get questions => _questions;
  int get currentIndex => _currentIndex;
  Question get currentQuestion => _questions[_currentIndex];
  int get score => _score; // نقاط المستخدم

  bool get hasMistake => _hasMistake;
  int get totalQuestions => _questions.length;

  // فقط تفحص إن كانت الإجابة صحيحة (لا تتقدم للسؤال التالي)
  bool isAnswerCorrect(int selectedIndex) {
    return currentQuestion.correctIndex == selectedIndex;
  }

  // تقدّم لِلــسؤال التالي (تُستخدم بعد انتظار تلوين الأزرار)
  void advanceToNext() {
    if (_currentIndex < _questions.length - 1) {
      _currentIndex++;
      notifyListeners();
    } else {
      // إن وصلت لنهاية الأسئلة، لا نفعل شيء هنا — العرض (View) يتعامل مع التنقل إلى شاشة الفوز
      notifyListeners();
    }
  }
  void markMistake() {
    _hasMistake = true;
    notifyListeners();
  }
  void submitAnswer(int selectedIndex) {
    if (isAnswerCorrect(selectedIndex)) {
      _score++; // زيادة النقاط داخل الـ ViewModel
    } else {
      markMistake(); // تسجيل الخطأ
    }
    notifyListeners(); // إذا كنت تريد تحديث الواجهة
  }

  bool isLastQuestion() {
    return _currentIndex == _questions.length - 1;
  }


  void reset() {
    _currentIndex = 0;
    _score = 0;        // إذا لديك score
    _hasMistake = false;
    notifyListeners();
  }

}
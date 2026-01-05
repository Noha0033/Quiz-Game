import 'package:flutter/foundation.dart';
import '../../core/helper_service/ILeaderboardRepository.dart';
import '../Model/UserScore.dart';


/// ViewModel خاص باللوحة.
/// مسؤول عن تحميل البيانات وترتيبها، ولا يتعامل مع تفاصيل العرض (Single Responsibility).
class LeaderboardViewModel extends ChangeNotifier {
  final ILeaderboardRepository _repository;

  LeaderboardViewModel(this._repository) {
    // تحميل البيانات فور إنشاء الـ ViewModel
    load();
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<UserScore> _items = [];
  List<UserScore> get items => List.unmodifiable(_items);

  List<UserScore> get topThree => _items.length >= 3 ? _items.sublist(0, 3) : List.unmodifiable(_items);
  List<UserScore> get rest => _items.length > 3 ? _items.sublist(3) : const [];

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    try {
      final data = await _repository.fetchLeaderboard();
      // تأكد من ترتيب البيانات تصاعد/تنازل إن لزم
      data.sort((a, b) => b.score.compareTo(a.score));
      _items = data;
    } catch (e) {
      // هنا يمكن إدراج معالجة أخطاء أو تعيين حالة خطأ
      _items = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // إعادة تحميل (مثال)
  Future<void> refresh() async {
    await load();
  }
}
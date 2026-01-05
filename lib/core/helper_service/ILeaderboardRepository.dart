import 'dart:async';
import '../../features/Model/UserScore.dart';

/// تجريد للمصدر البياني (Repository) — يتبع مبدأ Dependency Inversion (SOLID)
abstract class ILeaderboardRepository {
  Future<List<UserScore>> fetchLeaderboard({int limit = 100});
}

/// تنفيذ تجريبي للمستودع — يعيد بيانات ثابتة بعد تأخير بسيط.
/// في التطبيق الحقيقي استبدل هذا بتنفيذ يستدعي API.
class MockLeaderboardRepository implements ILeaderboardRepository {
  @override
  Future<List<UserScore>> fetchLeaderboard({int limit = 100}) async {
    await Future.delayed(const Duration(milliseconds: 600)); // محاكاة تأخير
    // بيانات تجريبية (ترتيب تنازلي حسب score)
    final data = List<UserScore>.generate(20, (i) {
      final rank = i + 1;
      final scores = [
        2500,
        2300,
        2200,
        2150,
        2140,
        2130,
        2120,
        2110,
        2090,
        2080,
        2075,
        2070,
        2060,
        2050,
        2040,
        2030,
        2020,
        2010,
        2000,
        1990
      ];
      final names = [
        'ياسمين احمد',
        'سارة احمد',
        'محمد احمد',
        'زينب علي',
        'يار محمد',
        'مروى خالد',
        'خالد علي',
        'انا',
        'علا احمد',
        'نوره محمد',
        'صالح علي',
        'خالد صلاح',
        'عبدالله',
        'هاجر',
        'سيد',
        'منى',
        'سلمى',
        'طارق',
        'عمر',
        'ريم',
      ];
      return UserScore(
        id: 'u$rank',
        name: names[i],
        score: scores[i],
        avatarUrl: 'https://i.pravatar.cc/150?img=${(i % 70) + 1}',
      );
    });
    return data.take(limit).toList();
  }
}
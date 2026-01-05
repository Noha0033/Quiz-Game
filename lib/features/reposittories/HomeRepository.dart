
import '../Model/homeModel.dart';

abstract class HomeRepository {
  /// يحصل على النقاط الحالية للمستخدم
  Future<int> fetchUserPoints();

  /// يحصل على العروض المتاحة لشراء الكروت
  Future<List<RewardOffer>> fetchOffers();

  /// محاكاة شراء عرض (قد يعود بنتيجة نجاح/فشل)
  Future<bool> purchaseOffer(String offerId);
}
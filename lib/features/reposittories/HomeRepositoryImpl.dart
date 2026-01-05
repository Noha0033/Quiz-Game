import 'dart:async';
import '../Model/homeModel.dart';
import 'HomeRepository.dart';


/// تنفيذ بسيط محلي (mock). تتبع مبدأ فصل الواجهة عن التنفيذ.
class HomeRepositoryImpl implements HomeRepository {
  int _mockPoints = 1500;

  final List<RewardOffer> _offers = [
    RewardOffer(
      id: 'o1',
      title: 'ري 250',
      subtitle: 'اشترِ كرت بقيمة 250ري واحصل على 25 نقطة',
      price: 250,
      points: 25,
    ),
    RewardOffer(
      id: 'o2',
      title: 'ري 500',
      subtitle: 'اشترِ كرت بقيمة 500ري واحصل على 50 نقطة',
      price: 500,
      points: 50,
    ),
    RewardOffer(
      id: 'o3',
      title: 'ري 1000',
      subtitle: 'اشترِ كرت بقيمة 1000ري واحصل على 100 نقطة',
      price: 1000,
      points: 100,
    ),
  ];

  @override
  Future<int> fetchUserPoints() async {
    // محاكاة تأخير شبكي
    await Future.delayed(const Duration(milliseconds: 400));
    return _mockPoints;
  }

  @override
  Future<List<RewardOffer>> fetchOffers() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List<RewardOffer>.from(_offers);
  }

  @override
  Future<bool> purchaseOffer(String offerId) async {
    await Future.delayed(const Duration(seconds: 1));
    final offer = _offers.firstWhere((o) => o.id == offerId, orElse: () => throw Exception('Offer not found'));
    // محاكاة نجاح الشراء وتحديث النقاط
    _mockPoints += offer.points;
    return true;
  }
}
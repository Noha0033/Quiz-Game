import 'package:flutter/material.dart';

import '../../core/helper_service/CountdownService.dart';
import '../Model/homeModel.dart';
import '../reposittories/HomeRepository.dart';

class HomeViewModel extends ChangeNotifier {
  HomeRepository _repository;
  final CountdownService _countdownService = CountdownService();

  HomeViewModel(this._repository) {
    _init();
  }

  // Allows runtime update of repository (used by ProxyProvider)
  void updateRepository(HomeRepository repo) {
    _repository = repo;
  }

  // View state:
  int userPoints = 0;
  List<RewardOffer> offers = [];
  String countdownText = '';
  bool loading = false;

  Future<void> _init() async {
    await loadData();
    _startCountdown();
  }

  Future<void> loadData() async {
    loading = true;
    notifyListeners();
    userPoints = await _repository.fetchUserPoints();
    offers = await _repository.fetchOffers();
    loading = false;
    notifyListeners();
  }

  Future<bool> purchase(String offerId) async {
    loading = true;
    notifyListeners();
    final result = await _repository.purchaseOffer(offerId);
    // Refresh points after purchase
    userPoints = await _repository.fetchUserPoints();
    loading = false;
    notifyListeners();
    return result;
  }

  void _startCountdown() {
    final initial = const Duration(days: 2, hours: 22, minutes: 30, seconds: 48);
    _countdownService.start(initial, (remaining) {
      final days = remaining.inDays;
      final hours = remaining.inHours % 24;
      final minutes = remaining.inMinutes % 60;
      final seconds = remaining.inSeconds % 60;

      countdownText =
      '${days}ي : ${hours.toString().padLeft(2, '0')}س : ${minutes.toString().padLeft(2, '0')}د : ${seconds.toString().padLeft(2, '0')}ث';

      notifyListeners();
    }, onComplete: () {
      countdownText = 'انتهى التوقيت';
      notifyListeners();
    });
  }



  @override
  void dispose() {
    _countdownService.dispose();
    super.dispose();
  }
}
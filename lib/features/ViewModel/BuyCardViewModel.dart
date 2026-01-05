import 'package:flutter/material.dart';

class BuyCardViewModel extends ChangeNotifier {
  /// القيم المختارة
  String? _selectedCard;
  String? _selectedWallet;

  /// القوائم
  final List<String> _cards = const [
    'ريال يمني 250',
    'ريال يمني 500',
    'ريال يمني 1000',
    'ريال يمني 1500',
  ];


  final List<String> _wallets = const [
    'محفظتي',
    'جيب',
    'فلوسك',
    'ون كاش',
    'كاك بنك',
  ];

  /// Getters
  String? get selectedCard => _selectedCard;
  String? get selectedWallet => _selectedWallet;

  List<String> get cards => _cards;
  List<String> get wallets => _wallets;

  /// Validation
  bool get isCardSelected => _selectedCard != null;
  bool get isWalletSelected => _selectedWallet != null;

  bool get isValid => isCardSelected && isWalletSelected;

  /// اختيار البطاقة
  void selectCard(String? value) {
    if (_selectedCard == value) return;
    _selectedCard = value;
    notifyListeners();
  }

  /// اختيار المحفظة
  void selectWallet(String? value) {
    if (_selectedWallet == value) return;
    _selectedWallet = value;
    notifyListeners();
  }

  /// إعادة التهيئة (مفيد عند الرجوع أو logout)
  void reset() {
    _selectedCard = null;
    _selectedWallet = null;
    notifyListeners();
  }
}

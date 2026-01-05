import 'package:flutter/material.dart';

import '../../features/View/Pay/Cak_Bank/CakBank_home.dart';
import '../../features/View/Pay/Flousak/Flousak_home.dart';
import '../../features/View/Pay/Jeeb/Jeeb_home.dart';
import '../../features/View/Pay/Mahfazti/Mahfazti_home.dart';
import '../../features/View/Pay/OneCash/OneCash_home.dart';

class WalletNavigator {
  static void goToWalletScreen({
    required BuildContext context,
    required String selectedWallet,
  }) {
    switch (selectedWallet) {
      case 'فلوسك':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => FlousakWalletHome()),
        );
        break;
      case 'جيب':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => JeebWalletHome()),
        );
        break;
      case 'كاك بنك':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CakBankWalletHome()),
        );
        break;
      case 'ون كاش':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => OneCashWalletHome()),
        );
        break;
      case 'محفظتي': // لو في خامسة مختلفة
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => MahfaztiWalletHome()),
        );
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('اختر المحفظة أولاً')),
        );
    }
  }
}

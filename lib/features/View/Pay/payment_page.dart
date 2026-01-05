import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/helper_service/ThemeService.dart';
import '../../../core/helper_service/WalletNavigator.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/widgets/card_container.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../../../core/widgets/primary_button.dart';
import '../../ViewModel/BuyCardViewModel.dart';

class BuyCardScreen extends StatefulWidget {
  const BuyCardScreen({Key? key}) : super(key: key);

  @override
  State<BuyCardScreen> createState() => _BuyCardScreenState();
}

class _BuyCardScreenState extends State<BuyCardScreen> {
  final ThemeService _themeService = ThemeService();

  final FocusNode _cardFocusNode = FocusNode();
  final FocusNode _walletFocusNode = FocusNode();

  @override
  void dispose() {
    _cardFocusNode.dispose();
    _walletFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isdark = context.watch<ThemeService>().isDark;

    return ChangeNotifierProvider(
      create: (_) => BuyCardViewModel(),
      child: Scaffold(
        backgroundColor: isdark ? AppColors.darktheme : AppColors.colors_yellow,
        body: Stack(
          children: [
            // الخلفية
            SizedBox.expand(
              child: Image.asset("assets/images/Frame5.png", fit: BoxFit.cover),
            ),

            const Positioned(top: 0, left: 0, child: CustomBackButton()),

            // محتوى الشاشة
            Center(
              child: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: IntrinsicHeight(
                          child: Directionality(
                            textDirection: TextDirection.rtl,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                top: 120,
                                bottom: 150,
                              ),
                              child: CardContainer(
                                width: 345,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 25,
                                  vertical: 15,
                                ),
                                child: Consumer<BuyCardViewModel>(
                                  builder: (context, vm, _) {
                                    return Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const SizedBox(height: 50),

                                        // العنوان
                                        const Text(
                                          'شراء كرت',
                                          style: TextStyle(
                                            fontFamily: 'Cairo',
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black, // لا تغيير
                                          ),
                                        ),

                                        const SizedBox(height: 8),

                                        // الوصف
                                        const Text(
                                          'قم بشراء كروت وزد فرصك في دخول السحب والفوز بجوائز ضخمة',
                                          textAlign: TextAlign.right,
                                          style: TextStyle(
                                            fontFamily: 'Cairo',
                                            fontSize: 14,
                                            color: Colors.black, // لا تغيير
                                            height: 1.5,
                                          ),
                                        ),

                                        const SizedBox(height: 20),

                                        // اختيار البطاقة
                                        DropdownButtonFormField<String>(
                                          key: const ValueKey('card_dropdown'),
                                          focusNode: _cardFocusNode,
                                          value: vm.selectedCard,
                                          hint: const Text(
                                            'اختر الكرت الذي تريد شرائه',
                                            textAlign: TextAlign.right,
                                            style: TextStyle(
                                              color: Colors.black,
                                            ),
                                          ),
                                          dropdownColor: Colors.white,
                                          decoration: InputDecoration(
                                            prefixIcon: const Icon(
                                              Icons.credit_card,
                                              color: Colors.black,
                                            ),
                                            suffixIcon: const Icon(
                                              Icons.arrow_drop_down,
                                              color: Colors.black,
                                            ),
                                            // السهم
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              borderSide: const BorderSide(
                                                color: Colors.black38,
                                                width: 1,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              borderSide: const BorderSide(
                                                color: Colors.black87,
                                                width: 1.5,
                                              ),
                                            ),
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                  vertical: 12,
                                                ),
                                          ),
                                          onChanged: (value) {
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                            vm.selectCard(value);
                                          },
                                          items: vm.cards.map((card) {
                                            final parts = card.split(' ');
                                            final number = parts.last;
                                            final text = parts
                                                .sublist(0, parts.length - 1)
                                                .join(' ');

                                            return DropdownMenuItem<String>(
                                              value: card,
                                              alignment: Alignment.centerRight,
                                              child: Row(
                                                textDirection:
                                                    TextDirection.rtl,
                                                children: [
                                                  Text(
                                                    number,
                                                    style: const TextStyle(
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    text,
                                                    style: const TextStyle(
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          }).toList(),
                                        ),

                                        const SizedBox(height: 28),

                                        // اختيار المحفظة
                                        DropdownButtonFormField<String>(
                                          key: const ValueKey(
                                            'wallet_dropdown',
                                          ),
                                          focusNode: _walletFocusNode,
                                          value: vm.selectedWallet,
                                          hint: const Text(
                                            'اختر المحفظة الإلكترونية',
                                            textAlign: TextAlign.right,
                                            style: TextStyle(
                                              color: Colors.black,
                                            ),
                                          ),
                                          dropdownColor: Colors.white,
                                          decoration: InputDecoration(
                                            prefixIcon: const Icon(
                                              Icons
                                                  .account_balance_wallet_outlined,
                                              color: Colors.black,
                                            ),
                                            suffixIcon: const Icon(
                                              Icons.arrow_drop_down,
                                              color: Colors.black,
                                            ),
                                            // السهم
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              borderSide: const BorderSide(
                                                color: Colors.black38,
                                                width: 1,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              borderSide: const BorderSide(
                                                color: Colors.black87,
                                                width: 1.5,
                                              ),
                                            ),
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                  vertical: 12,
                                                ),
                                          ),
                                          onChanged: (value) {
                                            FocusManager.instance.primaryFocus
                                                ?.unfocus();
                                            vm.selectWallet(value);
                                          },
                                          items: vm.wallets.map((wallet) {
                                            return DropdownMenuItem<String>(
                                              value: wallet,
                                              alignment: Alignment.centerRight,
                                              child: Text(
                                                wallet,
                                                textAlign: TextAlign.right,
                                                style: const TextStyle(
                                                  color: Colors.black,
                                                ),
                                              ),
                                            );
                                          }).toList(),
                                        ),

                                        const SizedBox(height: 60),

                                        // زر التالي مع حالة الضغط
                                        PrimaryButton(
                                          text: 'التالي',
                                          backgroundColor: isdark
                                              ? (vm.isValid
                                                    ? AppColors.darktheme
                                                    : Colors
                                                          .grey) // داكن إذا مختار، رمادي إذا لم يختار
                                              : AppColors.colors_yellow,
                                          textColor: isdark
                                              ? (vm.isValid
                                                    ? Colors.white
                                                    : Colors
                                                          .black) // أبيض إذا مختار، أسود إذا لم يختار
                                              : Colors.white,
                                          onPressed: vm.isValid
                                              ? () {
                                                  WalletNavigator.goToWalletScreen(
                                                    context: context,
                                                    selectedWallet:
                                                        vm.selectedWallet!,
                                                  );
                                                }
                                              : null,
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Decoration موحد + أيقونة تتغير مع الفوكس
  InputDecoration _dropdownDecoration({
    required bool isFocused,
    required bool hasValue,
    required IconData icon,
  }) {
    return InputDecoration(
      prefixIcon: Icon(
        icon,
        color: isFocused || hasValue ? Colors.black87 : Colors.black38,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: Colors.black38, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: Colors.black87, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    );
  }
}

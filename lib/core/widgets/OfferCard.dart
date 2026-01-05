import 'package:flutter/material.dart';
import '../../features/Model/homeModel.dart';


class OfferCard extends StatelessWidget {
  final RewardOffer offer;
  final VoidCallback onTap;
  final Color backgroundColor;

  const OfferCard({
    Key? key,
    required this.offer,
    required this.onTap,
    required this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // تصميم بطاقة بزاوية مميزة (مثل الصورة)
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 110,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8)],
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // شكل مقطوع بالطرف الأيسر (عنصر ديكور)
            Container(
              width: 60,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(14),
                  bottomLeft: Radius.circular(14),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                offer.title,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    offer.subtitle,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${offer.points} نقطة',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
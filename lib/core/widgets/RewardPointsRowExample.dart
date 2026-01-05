import 'package:flutter/material.dart';
import '../../features/Model/RewardPointModel.dart';
import 'RewardPointCard.dart';

class RewardPointsRowExample extends StatelessWidget {
  const RewardPointsRowExample({super.key});

  @override
  Widget build(BuildContext context) {
    final rewardPoints = [
      RewardPointModel(points: 1500, iconUrl: 'assets/images/icon1.png', rotation: 0),
      RewardPointModel(points: 1500, iconUrl: 'assets/images/icon2.png', rotation: 0),
      RewardPointModel(points: 1500, iconUrl: 'assets/images/icon3.png', rotation: -0.2),
    ];

    return SizedBox(
      height: 55, // ⭐ يلغي المسافة فوق وتحت فقط
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            RewardPointCard(
              model: rewardPoints[0],
              containerWidth: 100,
              containerHeight: 40,
              iconSize: 55,
              iconTop: 5,
              iconRight: 60,
              showPointText: false,
            ),

            const SizedBox(width: 18),

            RewardPointCard(
              model: rewardPoints[1],
              containerWidth: 100,
              containerHeight: 40,
              iconSize: 55,
              iconTop: 5,
              iconRight: 60,
              showPointText: false,
            ),

            const SizedBox(width: 18),

            Transform.translate(
              offset: const Offset(0, -2),
              child: RewardPointCard(
                model: rewardPoints[2],
                containerWidth: 120,
                containerHeight: 40,
                iconSize: 75,
                iconTop: 1,
                iconRight: 75,
                showPointText: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

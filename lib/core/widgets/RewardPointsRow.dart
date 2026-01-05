import 'dart:math';

import 'package:flutter/material.dart';

import '../../features/Model/RewardPointModel.dart';
import 'RewardPointCard.dart';

class RewardPointsRow extends StatelessWidget {
  const RewardPointsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final rewards = [
      RewardPointModel(
        points: 1500,
        iconUrl: 'assets/images/icon1.png',
        rotation: -10 * pi / 180,
      ),
      RewardPointModel(
        points: 1500,
        iconUrl: 'assets/images/icon2.png',
        rotation: 5 * pi / 180,
      ),
      RewardPointModel(
        points: 1500,
        iconUrl: 'assets/images/icon3.png',
        rotation: 12 * pi / 180,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: rewards.map((item) {
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: RewardPointCard(model: item),
            ),
          );
        }).toList(),
      ),
    );
  }
}

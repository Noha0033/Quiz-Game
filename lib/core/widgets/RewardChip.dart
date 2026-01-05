import 'package:flutter/material.dart';
import '../theme/AppColors.dart';

class RewardChip extends StatelessWidget {
  final int points;
  final String label;
  final IconData? icon;

  const RewardChip({
    Key? key,
    required this.points,
    required this.label,
    this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.orange.shade200),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          if (icon != null) Icon(icon, color: AppColors.accentOrange, size: 18),
          if (icon != null) const SizedBox(width: 6),
          Text(
            '$points نقطة',
            style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.darkText),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../../features/Model/UserScore.dart';
import '../theme/AppColors.dart';


class Podium extends StatelessWidget {
  final List<UserScore> topThree;
  const Podium({Key? key, required this.topThree}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // نتأكد من وجود 3 عناصر على الأقل — يمكن عرض بدائل إن لم تكن متوفرة
    final first = topThree.length > 0 ? topThree[0] : null;
    final second = topThree.length > 1 ? topThree[1] : null;
    final third = topThree.length > 2 ? topThree[2] : null;

    return SizedBox(
      height: 260,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [

          // عنوان نصي على الأعلى
          Positioned(
            top: 16,
            right: 16,
            left: 16,
            child: Column(
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: const [
                          Icon(Icons.emoji_events, color: Colors.orange, size: 18),
                          SizedBox(width: 6),
                          Text('نقطة 2110', style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    'اللاعبين — اجب على الاسئلة وكن واحد منهم',
                    style: const TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PodiumBlock extends StatelessWidget {
  final int rank;
  final UserScore? user;
  final double height;
  final Color color;
  final bool isCenter;

  const _PodiumBlock({
    Key? key,
    required this.rank,
    required this.user,
    required this.height,
    required this.color,
    this.isCenter = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final avatarSize = isCenter ? 74.0 : 56.0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // avatar
        CircleAvatar(
          radius: avatarSize / 2,
          backgroundImage: user != null ? NetworkImage(user!.avatarUrl) : null,
          backgroundColor: Colors.grey.shade200,
        ),
        const SizedBox(height: 8),
        // block
        Container(
          width: isCenter ? 120 : 86,
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: Offset(0, 4))],
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('$rank', style: const TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold)),
                if (user != null) ...[
                  const SizedBox(height: 8),
                  Text('${user!.score}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(user!.name, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
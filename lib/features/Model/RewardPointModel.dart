class RewardPointModel {
  final int points;
  final String iconUrl;
  final double rotation; // بالراديان
  final bool isActive;

  RewardPointModel({
    required this.points,
    required this.iconUrl,
    this.rotation = 0,
    this.isActive = true,
  });
}

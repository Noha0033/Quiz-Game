class RewardOffer {
  final String id;
  final String title;
  final String subtitle;
  final int price; // value in currency
  final int points;

  RewardOffer({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.points,
  });
}
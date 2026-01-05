class UserScore {
  final String id;
  final String name;
  final int score;
  final String avatarUrl;

  UserScore({
    required this.id,
    required this.name,
    required this.score,
    required this.avatarUrl,
  });

  // helper to copy with if needed in future
  UserScore copyWith({
    String? id,
    String? name,
    int? score,
    String? avatarUrl,
  }) {
    return UserScore(
      id: id ?? this.id,
      name: name ?? this.name,
      score: score ?? this.score,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
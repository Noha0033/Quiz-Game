class Profile {
  final String name;
  final int points;
  final String phoneNumber;
  final String imageUrl;

  Profile({
    required this.name,
    required this.points,
    required this.phoneNumber,
    required this.imageUrl,
  });

  Profile copyWith({
    String? name,
    int? points,
    String? phoneNumber,
    String? imageUrl,
  }) {
    return Profile(
      name: name ?? this.name,
      points: points ?? this.points,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
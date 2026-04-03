class UserProfile {
  final String name;
  final String email;
  final String phoneNumber;
  final String profileImage;
  final int rewardPoints;

  UserProfile({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.profileImage,
    required this.rewardPoints,
  });

  UserProfile copyWith({
    String? name,
    String? email,
    String? phoneNumber,
    String? profileImage,
    int? rewardPoints,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImage: profileImage ?? this.profileImage,
      rewardPoints: rewardPoints ?? this.rewardPoints,
    );
  }
}

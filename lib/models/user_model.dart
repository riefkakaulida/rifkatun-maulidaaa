class User {
  final String id;
  final String name;
  final String email;
  final String nim;
  final String department;
  final String profileImageUrl;
  final String phoneNumber;
  final String? bio;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.nim,
    required this.department,
    required this.profileImageUrl,
    required this.phoneNumber,
    this.bio,
  });
}

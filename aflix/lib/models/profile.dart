class UserProfile {
  final String id;
  final String name;
  final String avatarUrl;
  final bool isKids;

  UserProfile({
    required this.id,
    required this.name,
    required this.avatarUrl,
    this.isKids = false,
  });
}

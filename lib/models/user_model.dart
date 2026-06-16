class User {
  final String username;
  final String password;
  final UserRole role;

  User({
    required this.username,
    required this.password,
    required this.role,
  });
}

enum UserRole {
  santri,
  ustadz,
  admin,
}
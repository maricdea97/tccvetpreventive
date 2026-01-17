import 'user_role.dart';

class AppUser {
  final String id;
  final String email;
  final UserRole role;

  AppUser({
    required this.id,
    required this.email,
    required this.role,
  });

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'role': role.name,
    };
  }

  factory AppUser.fromMap(String id, Map<String, dynamic> map) {
    return AppUser(
      id: id,
      email: map['email'],
      role: UserRole.values.firstWhere(
        (r) => r.name == map['role'],
      ),
    );
  }
}


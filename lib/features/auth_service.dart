import '../core/app_user.dart';
import '../core/user_role.dart';

class AuthService {
  AppUser? currentUser;

  Future<AppUser> loginSimulated(String email, UserRole role) async {
  return AppUser(
    id: DateTime.now().toString(),
    email: email,
    role: role,
  );
}
}


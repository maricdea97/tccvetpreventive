import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../core/app_user.dart';
import '../core/user_role.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  Future<AppUser> register({
    required String email,
    required String password,
    required UserRole role,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = AppUser(
      id: cred.user!.uid,
      email: email,
      role: role,
    );

    await _db.collection('users').doc(user.id).set(user.toMap());

    return user;
  }

  Future<AppUser> login({
    required String email,
    required String password,
  }) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final doc =
        await _db.collection('users').doc(cred.user!.uid).get();

    return AppUser.fromMap(
      doc.id,
      doc.data()!,
    );
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}

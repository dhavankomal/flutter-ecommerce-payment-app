import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthDataSource {
  FirebaseAuthDataSource(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;

  // Stream<User?> authStateChanges() => _firebaseAuth.authStateChanges();
Stream<User?> authStateChanges() => _firebaseAuth.userChanges();
  Future<User> signIn({
    required String email,
    required String password,
  }) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = credential.user;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'user-not-found',
        message: 'Unable to retrieve the signed-in user.',
      );
    }
    return user;
  }

  // Future<User> signUp({
  //   required String displayName,
  //   required String email,
  //   required String password,
  // }) async {
  //   final credential = await _firebaseAuth.createUserWithEmailAndPassword(
  //     email: email,
  //     password: password,
  //   );
  //   final user = credential.user;
  //   if (user == null) {
  //     throw FirebaseAuthException(
  //       code: 'user-not-found',
  //       message: 'Unable to retrieve the newly created user.',
  //     );
  //   }

  //   await user.updateDisplayName(displayName);
  //   await user.reload();

  //   final refreshedUser = _firebaseAuth.currentUser;
  //   if (refreshedUser == null) {
  //     throw FirebaseAuthException(
  //       code: 'user-not-found',
  //       message: 'Account was created, but the user session could not be loaded.',
  //     );
  //   }
  //   return refreshedUser;
  // }
Future<User> signUp({
  required String displayName,
  required String email,
  required String password,
}) async {
  final credential = await _firebaseAuth.createUserWithEmailAndPassword(
    email: email.trim(),
    password: password,
  );

  final user = credential.user;

  if (user == null) {
    throw FirebaseAuthException(
      code: 'user-not-found',
      message: 'Unable to retrieve the newly created user.',
    );
  }

  await user.updateDisplayName(displayName);
  await user.sendEmailVerification();
  await user.reload();

  final refreshedUser = _firebaseAuth.currentUser;

  if (refreshedUser == null) {
    throw FirebaseAuthException(
      code: 'user-not-found',
      message: 'Account was created, but the user session could not be loaded.',
    );
  }

  return refreshedUser;
}
  Future<void> signOut() => _firebaseAuth.signOut();
}

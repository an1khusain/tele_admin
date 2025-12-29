import 'package:admin/database/db_helper.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static User? get currentUser => _auth.currentUser;

  static Future<dynamic> loginAdmin(String email, String password) async {
    try {
      // Sign in with email and password
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      // Check if user has UID
      if (credential.user?.uid == null) {
        await _auth.signOut(); // Clean up if no UID
        return false;
      }

      // Verify admin status
      final bool isUserAdmin = await DbHelper.isAdmin(credential.user!.uid);

      // If not admin, log them out immediately
      if (!isUserAdmin) {
        await _auth.signOut();
        return false;
      }

      return true;

    } on FirebaseAuthException catch (e) {
      // Handle specific auth errors
      if (e.code == 'user-not-found' ||
          e.code == 'wrong-password' ||
          e.code == 'invalid-credential') {
        return false;
      } else if (e.code == 'too-many-requests') {
        throw 'Too many login attempts. Please try again later.';
      } else {
        throw 'Login failed: ${e.message}';
      }
    } catch (e) {
      throw 'An unexpected error occurred. Please try again.';
    }
  }

  static Future<void> logout() async {
    await _auth.signOut();
  }

  // Check if current user is admin (for session validation)
  static Future<bool> isCurrentUserAdmin() async {
    final user = _auth.currentUser;
    if (user == null) return false;
    return await DbHelper.isAdmin(user.uid);
  }
}
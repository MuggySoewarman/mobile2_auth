import 'package:firebase_auth/firebase_auth.dart';

/// Hasil dari operasi autentikasi.
class AuthResult {
  final bool success;
  final String? message;
  const AuthResult.ok() : success = true, message = null;
  const AuthResult.error(this.message) : success = false;
}

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      await cred.user?.updateDisplayName(name.trim());
      await cred.user?.reload();
      return const AuthResult.ok();
    } on FirebaseAuthException catch (e) {
      return AuthResult.error(_translateError(e.code));
    } catch (_) {
      return const AuthResult.error('Terjadi kesalahan tidak terduga. Coba lagi.');
    }
  }

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return const AuthResult.ok();
    } on FirebaseAuthException catch (e) {
      return AuthResult.error(_translateError(e.code));
    } catch (_) {
      return const AuthResult.error('Terjadi kesalahan tidak terduga. Coba lagi.');
    }
  }

  Future<AuthResult> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      return const AuthResult.ok();
    } on FirebaseAuthException catch (e) {
      return AuthResult.error(_translateError(e.code));
    }
  }

  Future<void> logout() => _auth.signOut();

  /// Menerjemahkan kode error Firebase ke pesan Bahasa Indonesia.
  String _translateError(String code) {
    switch (code) {
      case 'invalid-email':
        return 'Format email tidak valid.';
      case 'user-disabled':
        return 'Akun ini telah dinonaktifkan.';
      case 'user-not-found':
        return 'Akun dengan email ini tidak ditemukan. Silakan daftar dulu.';
      case 'wrong-password':
        return 'Password salah.';
      case 'invalid-credential':
      case 'invalid-login-credentials':
        return 'Email atau password salah.';
      case 'email-already-in-use':
        return 'Email sudah terdaftar. Gunakan email lain atau login.';
      case 'weak-password':
        return 'Password terlalu lemah. Gunakan minimal 8 karakter.';
      case 'operation-not-allowed':
        return 'Login Email/Password belum diaktifkan di Firebase Console.';
      case 'too-many-requests':
        return 'Terlalu banyak percobaan. Coba lagi beberapa saat lagi.';
      case 'network-request-failed':
        return 'Tidak ada koneksi internet. Periksa jaringan Anda.';
      default:
        return 'Terjadi kesalahan ($code). Silakan coba lagi.';
    }
  }
}
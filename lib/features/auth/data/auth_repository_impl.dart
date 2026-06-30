import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import '../../../core/errors/app_exception.dart';
import '../domain/auth_repository.dart';
import '../domain/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _auth;

  AuthRepositoryImpl(this._auth);

  @override
  Future<UserModel?> getCurrentUser() async {
    final user = _auth.currentUser;
    return user == null ? null : _toUserModel(user);
  }

  @override
  Future<bool> isLoggedIn() async {
    return _auth.currentUser != null;
  }

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim().toLowerCase(),
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw AppException.unknown('Data pengguna Firebase tidak ditemukan.');
      }
      return _toUserModel(user);
    } on FirebaseAuthException catch (error) {
      throw _mapFirebaseError(error);
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.unknown('Terjadi kesalahan saat memproses login.');
    }
  }

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim().toLowerCase(),
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw AppException.unknown('Akun Firebase gagal dibuat.');
      }

      final normalizedName = name.trim();
      try {
        await user.updateDisplayName(normalizedName);
        await user.reload();
      } on FirebaseAuthException {
        // Akun tetap valid walaupun sinkronisasi displayName sementara gagal.
      }

      return _toUserModel(
        _auth.currentUser ?? user,
        fallbackName: normalizedName,
      );
    } on FirebaseAuthException catch (error) {
      throw _mapFirebaseError(error);
    } on AppException {
      rethrow;
    } catch (_) {
      throw AppException.unknown('Terjadi kesalahan saat mendaftarkan akun.');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _auth.signOut();
    } on FirebaseAuthException catch (error) {
      throw _mapFirebaseError(error);
    } catch (_) {
      throw AppException.unknown('Terjadi kesalahan saat logout.');
    }
  }

  UserModel _toUserModel(User user, {String? fallbackName}) {
    final email = user.email ?? '';
    final creationTime = user.metadata.creationTime;
    return UserModel(
      id: user.uid,
      name: _resolveName(user, fallbackName),
      email: email,
      createdAt: creationTime == null
          ? ''
          : DateFormat('yyyy-MM-dd HH:mm:ss').format(creationTime),
    );
  }

  String _resolveName(User user, String? fallbackName) {
    final displayName = user.displayName?.trim();
    if (displayName != null && displayName.isNotEmpty) return displayName;
    if (fallbackName != null && fallbackName.isNotEmpty) return fallbackName;
    final email = user.email ?? '';
    if (email.contains('@')) return email.split('@').first;
    return 'Pengguna';
  }

  AppException _mapFirebaseError(FirebaseAuthException error) {
    switch (error.code) {
      case 'email-already-in-use':
        return AppException.server('Email sudah terdaftar.');
      case 'invalid-email':
        return AppException.server('Format email tidak valid.');
      case 'weak-password':
        return AppException.server('Password terlalu lemah.');
      case 'user-disabled':
        return AppException.server('Akun ini telah dinonaktifkan.');
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return AppException.server('Email atau password tidak sesuai.');
      case 'too-many-requests':
        return AppException.server(
          'Terlalu banyak percobaan. Silakan coba lagi nanti.',
        );
      case 'network-request-failed':
        return AppException.network('Tidak ada koneksi internet.');
      case 'operation-not-allowed':
        return AppException.server(
          'Login Email/Password belum diaktifkan di Firebase.',
        );
      default:
        return AppException.server(
          error.message ?? 'Autentikasi Firebase gagal.',
        );
    }
  }
}

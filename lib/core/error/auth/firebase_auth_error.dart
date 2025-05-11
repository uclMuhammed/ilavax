import 'package:firebase_auth/firebase_auth.dart';

FirebaseAuthException handleAuthException(FirebaseAuthException e) {
  switch (e.code) {
    case 'weak-password':
      return FirebaseAuthException(code: e.code, message: 'Şifre çok zayıf.');
    case 'email-already-in-use':
      return FirebaseAuthException(
          code: e.code, message: 'Bu e-posta adresi zaten kullanımda.');
    case 'invalid-email':
      return FirebaseAuthException(
          code: e.code, message: 'Geçersiz e-posta adresi.');
    case 'operation-not-allowed':
      return FirebaseAuthException(
          code: e.code, message: 'E-posta/şifre girişi devre dışı bırakılmış.');
    case 'network-request-failed':
      return FirebaseAuthException(
          code: e.code, message: 'İnternet bağlantınızı kontrol edin.');
    case 'user-not-found':
      return FirebaseAuthException(
          code: e.code,
          message: 'Bu e-posta adresiyle kayıtlı bir kullanıcı bulunamadı.');
    case 'wrong-password':
      return FirebaseAuthException(
          code: e.code, message: 'Hatalı şifre girdiniz.');
    case 'too-many-requests':
      return FirebaseAuthException(
          code: e.code,
          message:
              'Çok fazla başarısız giriş denemesi yaptınız. Lütfen daha sonra tekrar deneyin.');
    case 'user-disabled':
      return FirebaseAuthException(
          code: e.code, message: 'Bu kullanıcı hesabı devre dışı bırakılmış.');
    case 'invalid-credential':
      return FirebaseAuthException(
          code: e.code, message: 'Girilen bilgiler yanlış veya hatalı.');
    default:
      return FirebaseAuthException(
          code: e.code, message: 'Bir hata oluştu: ${e.message}');
  }
}

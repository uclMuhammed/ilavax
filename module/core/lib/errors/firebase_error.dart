import 'package:firebase_auth/firebase_auth.dart';

class FirebaseError {}

String handleAuthError(FirebaseAuthException e) {
  switch (e.code) {
    case 'weak-password':
      return 'Şifre çok zayıf. Lütfen daha güçlü bir şifre seçin.';
    case 'email-already-in-use':
      return 'Bu e-posta adresi zaten kullanımda.';
    case 'invalid-email':
      return 'Geçersiz e-posta adresi.';
    case 'operation-not-allowed':
      return 'E-posta/şifre girişi devre dışı bırakılmış.';
    case 'network-request-failed':
      return 'İnternet bağlantınızı kontrol edin.';
    case 'user-not-found':
      return 'Bu e-posta adresiyle kayıtlı bir kullanıcı bulunamadı.';
    case 'wrong-password':
      return 'Hatalı şifre girdiniz.';
    case 'too-many-requests':
      return 'Çok fazla başarısız giriş denemesi yaptınız. Lütfen daha sonra tekrar deneyin.';
    case 'user-disabled':
      return 'Bu kullanıcı hesabı devre dışı bırakılmış.';
    case 'invalid-credential':
      return 'Girilen bilgiler yanlış veya hatalı.';
    case 'account-exists-with-different-credential':
      return 'Bu e-posta adresi farklı bir giriş yöntemiyle kullanılıyor.';
    case 'credential-already-in-use':
      return 'Bu kimlik bilgisi başka bir kullanıcı hesabıyla ilişkilendirilmiş.';
    case 'expired-action-code':
      return 'İşlem kodu süresi dolmuş.';
    case 'invalid-action-code':
      return 'Geçersiz işlem kodu.';
    case 'invalid-verification-code':
      return 'Geçersiz doğrulama kodu.';
    case 'invalid-verification-id':
      return 'Geçersiz doğrulama kimliği.';
    case 'missing-verification-code':
      return 'Doğrulama kodu eksik.';
    case 'missing-verification-id':
      return 'Doğrulama kimliği eksik.';
    case 'quota-exceeded':
      return 'Kota aşıldı.';
    default:
      return 'Bir hata oluştu: ${e.message}';
  }
}

String handleFirestoreError(FirebaseException e) {
  switch (e.code) {
    case 'permission-denied':
      return 'Bu notu görüntülemek veya düzenlemek için yetkiniz bulunmuyor.';
    case 'not-found':
      return 'İstenen not bulunamadı.';
    case 'already-exists':
      return 'Bu not zaten mevcut.';
    case 'resource-exhausted':
      return 'Not oluşturma limitiniz doldu.';
    case 'failed-precondition':
      return 'Not işlemi için gerekli koşullar sağlanamadı.';
    case 'aborted':
      return 'Not işlemi iptal edildi.';
    case 'out-of-range':
      return 'Not işlemi geçersiz aralıkta.';
    case 'unimplemented':
      return 'Bu not işlemi henüz desteklenmiyor.';
    case 'internal':
      return 'Not işlemi sırasında bir hata oluştu.';
    case 'unavailable':
      return 'Not servisi şu anda kullanılamıyor.';
    case 'data-loss':
      return 'Not verilerinde kayıp oluştu.';
    case 'unauthenticated':
      return 'Not işlemleri için giriş yapmanız gerekiyor.';
    default:
      return 'Bir hata oluştu: ${e.message}';
  }
}

String handleStorageError(FirebaseException e) {
  switch (e.code) {
    case 'object-not-found':
      return 'Not ekindeki dosya bulunamadı.';
    case 'bucket-not-found':
      return 'Not depolama alanı bulunamadı.';
    case 'project-not-found':
      return 'Not projesi bulunamadı.';
    case 'quota-exceeded':
      return 'Not ekleri için depolama kotanız doldu.';
    case 'unauthenticated':
      return 'Not eklerini görüntülemek için giriş yapmanız gerekiyor.';
    case 'unauthorized':
      return 'Bu not ekini görüntülemek için yetkiniz yok.';
    case 'retry-limit-exceeded':
      return 'Not eki yükleme denemesi limiti aşıldı.';
    case 'invalid-checksum':
      return 'Not ekindeki dosya bozuk olabilir.';
    case 'canceled':
      return 'Not eki yükleme işlemi iptal edildi.';
    case 'invalid-argument':
      return 'Not eki için geçersiz parametre.';
    case 'invalid-default-bucket':
      return 'Not ekleri için depolama alanı yapılandırması hatalı.';
    case 'cannot-slice-blob':
      return 'Not ekindeki dosya işlenemiyor.';
    case 'server-file-wrong-size':
      return 'Not ekindeki dosya boyutu hatalı.';
    case '403':
      return 'Profil resmine erişim izniniz yok. Lütfen giriş yapın veya oturumunuzu yenileyin.';
    default:
      return 'Bir hata oluştu: ${e.message}';
  }
}

String handleNetworkImageError(String url, int statusCode) {
  switch (statusCode) {
    case 403:
      return 'Profil resmine erişim izniniz yok. Lütfen giriş yapın veya oturumunuzu yenileyin.';
    case 404:
      return 'Profil resmi bulunamadı.';
    case 500:
      return 'Sunucu hatası nedeniyle profil resmi yüklenemedi.';
    default:
      return 'Profil resmi yüklenirken bir hata oluştu (Hata kodu: $statusCode)';
  }
}

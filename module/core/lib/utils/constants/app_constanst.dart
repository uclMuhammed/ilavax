class AppConstants {
  //Uygulama Bilgileri
  static const String appName = 'ILAVAX';
  static const String appVersion = '0.1.2';

  //Animasyon Süreleri
  static const Duration shortAnimationDuration = Duration(milliseconds: 400);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 800);
  static const Duration longAnimationDuration = Duration(milliseconds: 1200);

  //Kenar Boşukları
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;

  //Icon Boyutları
  static const double defaultIconSize = 26.0;
  static const double smallIconSize = 20.0;
  static const double largeIconSize = 32.0;

  //Köşe ovallikleri
  static const double defaultBorderRadius = 16.0;
  static const double smallBorderRadius = 8.0;
  static const double mediumBorderRadius = 12.0;
  static const double largeBorderRadius = 24.0;

  //Metin Boyutlar
  static const double largeHeadingSize = 28.0;
  static const double defaultHeadingSize = 24.0;
  static const double smallHeadingSize = 20.0;
  static const double largeBodySize = 16.0;
  static const double defaultBodySize = 14.0;
  static const double smallBodySize = 12.0;

  //Buton Metinleri
  static const String buttonSave = 'Kaydet';
  static const String buttonCancel = 'İptal';
  static const String buttonDelete = 'Sil';
  static const String buttonUpdate = 'Güncelle';
  static const String buttonConfirm = 'Onayla';
  static const String buttonContinue = 'Devam Et';
  static const String buttonLogin = 'Giriş Yap';
  static const String buttonRegister = 'Kayıt Ol';
  static const String buttonForgotPassword = 'Şifremi Unuttum';
  static const String buttonResetPassword = 'Şifremi Sıfırla';
  static const String buttonSend = 'Gönder';
  static const String buttonLogout = 'Çıkış Yap';
  static const String buttonInvite = 'Davet Et';
  static const String buttonAdd = 'Ekle';

  // Validasyon Sabitleri_______________________________________________________________________________________________

  // Minimum şifre uzunluğu
  static const int minPasswordLength = 8;

  // E-posta doğrulama regex
  static const String emailRegex = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';

  // Telefon numarası doğrulama regex
  static const String phoneRegex = r'^\+?[0-9]{10,15}$';

  // Özel karakter doğrulama regex
  static const String specialCharRegex = r'[!@#$%^&*(),.?":{}|<>]';

  // Sadece sayılar için regex
  static const String numberRegex = r'^[0-9]+$';

  // Sadece harfler için regex (Türkçe karakterler dahil)
  static const String lettersRegex = r'^[a-zA-ZğüşıöçĞÜŞİÖÇ\s]+$';

  // Minimum kullanıcı adı uzunluğu
  static const int minUsernameLength = 3;

  // Maksimum kullanıcı adı uzunluğu
  static const int maxUsernameLength = 20;
  //------------------------------------------------------------------------------------------------------------------------
}

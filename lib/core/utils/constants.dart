import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Uygulama genelinde kullanılan sabit değerler
class AppConstants {
  //Home current page
  static final currentPage = StateProvider<int>((ref) => 0);

  // Uygulama bilgileri
  static const String appName = 'ILAVAX';
  static const String appVersion = '1.0.0';

  // Animasyon süreleri
  static const Duration shortAnimationDuration = Duration(milliseconds: 400);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 800);
  static const Duration longAnimationDuration = Duration(milliseconds: 1200);

  // Sayfa geçiş animasyonu
  static const Duration pageTransitionDuration = Duration(milliseconds: 300);
  static const Curve pageTransitionCurve = Curves.easeOutCirc;

  // Kenar boşlukları
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;

  // İcon boyutları
  static const double iconSize = 24.0;
  static const double smallIconSize = 16.0;
  static const double largeIconSize = 32.0;

  // Köşe yuvarlaklıkları
  static const double defaultBorderRadius = 8.0;
  static const double cardBorderRadius = 16.0;
  static const double buttonBorderRadius = 12.0;
  static const double chipBorderRadius = 24.0;

  // Yükseklik ve genişlik değerleri
  static const double buttonHeight = 36.0;
  static const double formButtonHeight = 30.0;
  static const double inputHeight = 56.0;
  static const double appBarHeight = 56.0;
  static const double bottomNavBarHeight = 64.0;

  // Metin boyutları
  static const double headingLargeSize = 32.0;
  static const double headingMediumSize = 24.0;
  static const double headingSmallSize = 20.0;
  static const double bodyLargeSize = 16.0;
  static const double bodyMediumSize = 14.0;
  static const double bodySmallSize = 12.0;

  // Buton metinleri
  static const String buttonSave = 'Kaydet';
  static const String buttonCancel = 'İptal';
  static const String buttonDelete = 'Sil';
  static const String buttonUpdate = 'Güncelle';
  static const String buttonConfirm = 'Onayla';
  static const String buttonContinue = 'Devam Et';

  // Validasyon Sabitleri
  static const int minPasswordLength = 8; // Minimum şifre uzunluğu
  static const String emailRegex =
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$'; // E-posta doğrulama regex
  static const String phoneRegex =
      r'^\+?[0-9]{10,15}$'; // Telefon numarası doğrulama regex
  static const int minUsernameLength = 3; // Minimum kullanıcı adı uzunluğu
  static const int maxUsernameLength = 20; // Maksimum kullanıcı adı uzunluğu

  // Bildirim Sabitleri
  static const String notificationChannelDefault =
      'default_channel'; // Varsayılan bildirim kanalı
  static const String notificationChannelImportant =
      'important_channel'; // Önemli bildirimler kanalı
  static const String notificationChannelMessages =
      'messages_channel'; // Mesaj bildirimleri kanalı
  static const Duration notificationDisplayDuration =
      Duration(seconds: 4); // Bildirim gösterim süresi
  static const int maxNotificationsPerDay =
      10; // Günlük maksimum bildirim sayısı

  // Uygulama İlk Açılış Sabitleri
  static const String prefsKeyFirstLaunch =
      'is_first_launch'; // İlk açılış kontrolü için anahtar
  static const String prefsKeyOnboardingCompleted =
      'onboarding_completed'; // Karşılama ekranı tamamlandı mı
  static const String prefsKeyLastLoginDate =
      'last_login_date'; // Son giriş tarihi
  static const Duration sessionValidity =
      Duration(days: 30); // Oturum geçerlilik süresi
}

class AppRouteConstants {
  // Sayfa Rotaları
  static const String routeWelcome = '/welcome'; // Karşılama ekranı rotası
  static const String routeLogin = '/login'; // Giriş ekranı rotası
  static const String routeRegister = '/register'; // Kayıt ekranı rotası
  static const String routeEmailVerification =
      '/email-verification'; // Email doğrulama ekranı rotası
  static const String routeForgotPassword =
      '/forgot-password'; // Şifremi unuttum ekranı rotası
  static const String routeHome = '/home'; // Ana sayfa rotası
  static const String routeSettings = '/settings'; // Ayarlar sayfası rotası
  static const String routeProfile = '/profile'; // Profil sayfası rotası
}

class WelcomeStrings {
  static const String welcomeTitle = 'HOŞGELDİNİZ';
  static const String joinUs = 'BİZE KATIL';

  static const String welcomeDescription =
      'İşverenler ve çalışmak isteyenleri buluşturan, kısa süreli ve parttime iş fırsatlarını kolayca bulabileceğiniz yenilikçi platformunuz.';
}

class LoginStrings {
  static const String loginTitle = 'GİRİŞ YAP';
  static const String email = 'Email';
  static const String emailHint = 'ornek@mail.com';
  static const String password = 'Şifre';
  static const String passwordHint = 'Şifrenizi giriniz';
  static const String login = 'Giriş Yap';
  static const String dontHaveAccount = 'Hesabınız yok mu?';
  static const String signUp = 'Hesap Oluştur';
  static const String forgotPassword = 'Şifrenizi mi unuttunuz?';
  static const String rememberMe = 'Beni Hatırla';
  static const String emailRequired = 'Email alanı zorunludur';
  static const String invalidEmail = 'Geçersiz email adresi';
  static const String passwordRequired = 'Şifre alanı zorunludur';
  static const String passwordLength = 'Şifre en az 8 karakter olmalıdır';
  static const String showPassword = 'Şifreyi Göster';
}

class RegisterStrings {
  // Register Screen
  static const String registerTitle = 'KAYIT OL';
  static const String name = 'İsim';
  static const String nameHint = 'İsminizi giriniz';
  static const String surname = 'Soyisim';
  static const String surnameHint = 'Soyisminizi giriniz';
  static const String register = 'Kayıt Ol';
  static const String alreadyHaveAccount = 'Zaten bir hesabınız var mı?';
  static const String email = 'Email';
  static const String emailHint = 'ornek@mail.com';
  static const String password = 'Şifre';
  static const String passwordHint = 'Şifrenizi giriniz';
  static const String confirmPassword = 'Şifreyi Doğrula';
  static const String confirmPasswordHint = 'Şifrenizi tekrar giriniz';
  static const String passwordNotMatch = 'Şifreler eşleşmiyor';
  static const String passwordLength = 'Şifre en az 8 karakter olmalıdır';
  static const String showPassword = 'Şifreyi Göster';

  // Register Form Error Messages
  static const String nameError = 'İsim alanı boş bırakılamaz';
  static const String surnameError = 'Soyisim alanı boş bırakılamaz';
  static const String emailError = 'Geçersiz email adresi';
  static const String passwordError = 'Şifre en az 8 karakter olmalıdır';
  static const String confirmPasswordError = 'Şifreler eşleşmiyor';
  static const String error = 'Hata';

  // Login Screen TextSpan
  static const String login = 'Giriş Yap';
}

extension AppFormValidator on String {
  String? nameValidator() {
    if (isEmpty) {
      return RegisterStrings.nameError;
    }
    return null;
  }

  String? emailValidator() {
    if (isEmpty) {
      return RegisterStrings.emailError;
    } else if (!RegExp(AppConstants.emailRegex).hasMatch(this)) {
      return RegisterStrings.emailError;
    }
    return null;
  }

  String? passwordValidator() {
    if (isEmpty) {
      return RegisterStrings.passwordError;
    } else if (length < AppConstants.minPasswordLength) {
      return RegisterStrings.passwordLength;
    }
    return null;
  }

  String? confirmPasswordValidator(String value) {
    if (value.isEmpty) {
      return RegisterStrings.confirmPasswordError;
    } else if (value != this) {
      return RegisterStrings.confirmPasswordError;
    }
    return null;
  }
}

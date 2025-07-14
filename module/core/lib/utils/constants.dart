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
  static const double iconSize = 26.0;
  static const double smallIconSize = 20.0;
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

  // Bildirim Sabitleri
  static const String notificationChannelDefault = 'default_channel'; // Varsayılan bildirim kanalı
  static const String notificationChannelImportant = 'important_channel'; // Önemli bildirimler kanalı
  static const String notificationChannelMessages = 'messages_channel'; // Mesaj bildirimleri kanalı
  static const Duration notificationDisplayDuration = Duration(
    seconds: 4,
  ); // Bildirim gösterim süresi
  static const int maxNotificationsPerDay = 10; // Günlük maksimum bildirim sayısı

  // Uygulama İlk Açılış Sabitleri
  static const String prefsKeyFirstLaunch = 'is_first_launch'; // İlk açılış kontrolü için anahtar
  static const String prefsKeyOnboardingCompleted = 'onboarding_completed'; // Karşılama ekranı tamamlandı mı
  static const String prefsKeyLastLoginDate = 'last_login_date'; // Son giriş tarihi
  static const Duration sessionValidity = Duration(
    days: 30,
  ); // Oturum geçerlilik süresi
}

class AppRouteConstants {
  // Sayfa Rotaları
  static const String routeWelcome = '/welcome';
  static const String routeLogin = '/login';
  static const String routeRegister = '/register';
  static const String routeEmailVerification = '/email-verification';
  static const String routeForgotPassword = '/forgot-password';
  static const String routeHome = '/home';
  static const String routeSettings = '/settings';
  static const String routeProfile = '/profile';
  static const String routeTodoDetail = '/todo-detail';
  static const String routeNotifications = '/notifications';
  static const String plansDetail = '/plans_detail';
  static const String filteredPlans = '/filtered_plans';
  static const String testScreen = '/test_screen';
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
  static const String nameLength = 'İsim en az 3 karakter olmalıdır';
  static const String nameMaxLength = 'İsim en fazla 20 karakter olmalıdır';
  static const String specialCharError = 'Özel karakter kullanılamaz';
  static const String surnameError = 'Soyisim alanı boş bırakılamaz';
  static const String emailError = 'Geçersiz email adresi';
  static const String passwordError = 'Şifre en az 8 karakter olmalıdır';
  static const String confirmPasswordError = 'Şifreler eşleşmiyor';
  static const String numberError = 'Sayısal karakter kullanılamaz';
  static const String error = 'Hata';

  // Login Screen TextSpan
  static const String login = 'Giriş Yap';
}

extension AppFormValidator on String {
  String? nameValidator() {
    if (isEmpty) {
      return RegisterStrings.nameError;
    } else if (length < AppConstants.minUsernameLength) {
      return RegisterStrings.nameLength;
    } else if (length > AppConstants.maxUsernameLength) {
      return RegisterStrings.nameMaxLength;
    } else if (!RegExp(AppConstants.lettersRegex).hasMatch(this)) {
      return 'Sadece harf kullanabilirsiniz';
    } else if (contains(RegExp(AppConstants.specialCharRegex))) {
      return RegisterStrings.specialCharError;
    } else if (contains(RegExp(AppConstants.numberRegex))) {
      return RegisterStrings.numberError;
    } else if (trim().isEmpty) {
      return RegisterStrings.nameError;
    }
    return null;
  }

  String? specialCharValidator() {
    if (contains(RegExp(AppConstants.specialCharRegex))) {
      return RegisterStrings.specialCharError;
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

extension MyPadding on Widget {
  Padding get smallPadding => Padding(padding: EdgeInsets.all(AppConstants.smallPadding), child: this);

  Padding get largePadding => Padding(padding: EdgeInsets.all(AppConstants.largePadding), child: this);

  Padding get defaultPadding => Padding(
        padding: EdgeInsets.all(AppConstants.defaultPadding),
        child: this,
      );

  Padding get leftDefaultPadding => Padding(
        padding: EdgeInsets.only(left: AppConstants.defaultPadding),
        child: this,
      );

  Padding get leftSmallPadding => Padding(
        padding: EdgeInsets.only(left: AppConstants.smallPadding),
        child: this,
      );

  Padding get leftLargePadding => Padding(
        padding: EdgeInsets.only(left: AppConstants.largePadding),
        child: this,
      );

  Padding get rightDefaultPadding => Padding(
        padding: EdgeInsets.only(right: AppConstants.defaultPadding),
        child: this,
      );

  Padding get rightSmallPadding => Padding(
        padding: EdgeInsets.only(right: AppConstants.smallPadding),
        child: this,
      );

  Padding get rightLargePadding => Padding(
        padding: EdgeInsets.only(right: AppConstants.largePadding),
        child: this,
      );

  Padding get topDefaultPadding => Padding(
        padding: EdgeInsets.only(top: AppConstants.defaultPadding),
        child: this,
      );

  Padding get topSmallPadding => Padding(
        padding: EdgeInsets.only(top: AppConstants.smallPadding),
        child: this,
      );

  Padding get topLargePadding => Padding(
        padding: EdgeInsets.only(top: AppConstants.largePadding),
        child: this,
      );

  Padding get bottomDefaultPadding => Padding(
        padding: EdgeInsets.only(bottom: AppConstants.defaultPadding),
        child: this,
      );

  Padding get bottomSmallPadding => Padding(
        padding: EdgeInsets.only(bottom: AppConstants.smallPadding),
        child: this,
      );

  Padding get bottomLargePadding => Padding(
        padding: EdgeInsets.only(bottom: AppConstants.largePadding),
        child: this,
      );

  Padding get horizontalSmallPadding => Padding(
        padding: EdgeInsets.symmetric(horizontal: AppConstants.smallPadding),
        child: this,
      );

  Padding get horizontalDefaultPadding => Padding(
        padding: EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
        child: this,
      );

  Padding get horizontalLargePadding => Padding(
        padding: EdgeInsets.symmetric(horizontal: AppConstants.largePadding),
        child: this,
      );

  Padding get verticalSmallPadding => Padding(
        padding: EdgeInsets.symmetric(vertical: AppConstants.smallPadding),
        child: this,
      );

  Padding get verticalDefaultPadding => Padding(
        padding: EdgeInsets.symmetric(vertical: AppConstants.defaultPadding),
        child: this,
      );

  Padding get verticalLargePadding => Padding(
        padding: EdgeInsets.symmetric(vertical: AppConstants.largePadding),
        child: this,
      );

  Padding paddingAll(double padding) => Padding(padding: EdgeInsets.all(padding), child: this);

  Padding paddingsymmetric(double horizontal, double vertical) => Padding(
        padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
        child: this,
      );

  Padding paddingOnly({
    double top = 0,
    double bottom = 0,
    double left = 0,
    double right = 0,
  }) =>
      Padding(
        padding: EdgeInsets.only(
          top: top,
          bottom: bottom,
          left: left,
          right: right,
        ),
        child: this,
      );
}

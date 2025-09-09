// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'ShartFlix';

  @override
  String get home => 'Ana Sayfa';

  @override
  String get profile => 'Profil';

  @override
  String get login => 'Giriş Yap';

  @override
  String get register => 'Kayıt Ol';

  @override
  String get email => 'E-Posta';

  @override
  String get password => 'Şifre';

  @override
  String get name => 'Ad Soyad';

  @override
  String get passwordAgain => 'Şifre Tekrar';

  @override
  String get forgotPassword => 'Şifre Unuttum?';

  @override
  String get dontHaveAccount => 'Hesabınız yok mu?';

  @override
  String get haveAccount => 'Hesabınız var mı?';

  @override
  String get signUp => 'Kayıt Ol';

  @override
  String get signIn => 'Giriş Yap';

  @override
  String get loginWithCredentials => 'Kullanıcı bilgilerinle giriş yap';

  @override
  String get createAccount => 'Hesap Oluştur';

  @override
  String get enterCredentialsToRegister =>
      'Kullanıcı bilgilerini girerek kaydol';

  @override
  String get emailRequired => 'E-posta gerekli';

  @override
  String get validEmailRequired => 'Geçerli bir e-posta giriniz';

  @override
  String get passwordRequired => 'Şifre gerekli';

  @override
  String get passwordMinLength => 'Şifre en az 6 karakter olmalı';

  @override
  String get nameRequired => 'Ad Soyad gerekli';

  @override
  String get validNameRequired => 'Lütfen geçerli bir ad girin';

  @override
  String get passwordAgainRequired => 'Şifre tekrar gerekli';

  @override
  String get passwordsDoNotMatch => 'Şifreler eşleşmiyor';

  @override
  String get acceptTerms => 'Kullanıcı sözleşmesini ';

  @override
  String get termsAndConditions => 'okudum ve kabul ediyorum';

  @override
  String get pleaseReadTerms => ' Bu sözleşmeyi okuyarak devam ediniz lütfen.';

  @override
  String get acceptTermsError => 'Lütfen sözleşmeyi kabul edin';

  @override
  String get uploadPhoto => 'Fotoğraf Yükle';

  @override
  String get uploadPhotoDescription =>
      'Profil fotoğrafın için görsel yükleyebilirsin';

  @override
  String get continueText => 'Devam Et';

  @override
  String get skip => 'Atla';

  @override
  String get imageSelectedSuccessfully => 'Resim başarıyla seçildi!';

  @override
  String imageSelectionError(String error) {
    return 'Resim seçilirken hata oluştu: $error';
  }

  @override
  String get addPhoto => 'Fotograf Ekle';

  @override
  String get favorites => 'Beğendiklerim';

  @override
  String get noFavoriteMovies => 'Favori film bulunamadı';

  @override
  String get tryAgain => 'Tekrar dene';

  @override
  String get noMoviesFound => 'Film bulunamadı';

  @override
  String get readMore => 'Devamını Oku';

  @override
  String get readLess => 'Daha Az';

  @override
  String get limitedOffer => 'Sınırlı Teklif';

  @override
  String get bonusesYouWillReceive => 'Alacağınız Bonuslar';

  @override
  String get selectJetonPackage => 'Kilidi açmak için bir jeton paketi seçin';

  @override
  String get viewAllJeton => 'Tüm Jetonları Gör';

  @override
  String get jetonPackageDescription =>
      'Jeton paketin\'ni seçerek bonus kazanın ve yeni bölümlerin kilidini açın!';

  @override
  String get pageNotFound => 'Sayfa bulunamadı';

  @override
  String get jeton => 'Jeton';

  @override
  String get weekly => 'Başına haftalık';
}

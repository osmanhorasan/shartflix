class AppConstants {
  // Uygulama Bilgileri
  static const String appName = 'Shartflix';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';

  // API Sabitleri
  static const String baseUrl = 'https://caseapi.servicelabs.tech';

  static const String apiVersion = 'v1';
  static const int connectionTimeout = 30000; // 30 saniye
  static const int receiveTimeout = 30000; // 30 saniye

  // Auth API'ları
  static const String auth = '/user';
  static const String login = '/user/login';
  static const String register = '/user/register';
  static const String profile = '/user/profile';
  static const String upload = "/user/upload_photo";

  // Movie API'ları

  static const String movie = '/movie';
  static const String list = '/movie/list';
  static const String favorite = '/movie/favorites';



  // Cache Sabitleri (Bu sabitleri kullanmadım çünkü cache kullanmadım)
  static const int cacheMaxAge = 7; // 7 gün
  static const int cacheMaxSize = 100; // 100 MB

  // Animasyon Süreleri
  static const Duration splashDuration = Duration(seconds: 2);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);

  // Dosya Boyutları
  static const int maxImageSize = 5 * 1024 * 1024; // 5 MB
  static const int maxVideoSize = 100 * 1024 * 1024; // 100 MB
}

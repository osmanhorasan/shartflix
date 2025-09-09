# 🎬 Shartflix

**Shartflix**, Netflix benzeri bir film izleme uygulamasıdır. Flutter ile geliştirilmiş, modern ve kullanıcı dostu arayüze sahip bir mobil uygulamadır.

## 📱 Özellikler

### 🔐 Kimlik Doğrulama
- **Giriş Yapma**: E-posta ve şifre ile güvenli giriş
- **Kayıt Olma**: Yeni kullanıcı hesabı oluşturma
- **Profil Fotoğrafı**: Kullanıcı profil fotoğrafı yükleme
- **Oturum Yönetimi**: Güvenli token tabanlı oturum yönetimi

### 🏠 Ana Sayfa
- **Film Koleksiyonu**: Popüler filmlerin carousel görünümü
- **Film Detayları**: Film açıklamaları ve bilgileri
- **Sayfalama**: Film listesi için sayfa bazlı yükleme

### 👤 Profil Yönetimi
- **Kullanıcı Profili**: Kişisel bilgiler ve profil fotoğrafı
- **Favori Filmler**: Beğenilen filmlerin listesi
- **Dil Seçimi**: Türkçe ve İngilizce dil desteği

### 🎨 Kullanıcı Arayüzü
- **Modern Tasarım**: Material Design 3 prensiplerine uygun
- **Dark Mode**: Karanlık tema desteği
- **Responsive**: Farklı ekran boyutlarına uyumlu
- **Animasyonlar**: Lottie animasyonları ile zenginleştirilmiş

### 🌐 Çoklu Dil Desteği
- **Türkçe**: Tam Türkçe dil desteği
- **İngilizce**: Tam İngilizce dil desteği
- **Dinamik Dil Değiştirme**: Uygulama içi dil değiştirme

## 🛠️ Teknoloji Stack

### Frontend
- **Flutter**: ^3.8.1
- **Dart**: Modern Dart programlama dili
- **Material Design 3**: Google'ın en son tasarım sistemi

### State Management
- **Riverpod**: ^2.5.1 - Modern state management çözümü
- **Provider Pattern**: Temiz ve test edilebilir kod yapısı

### Network & API
- **Dio**: ^5.9.0 - HTTP client
- **Cookie Management**: Oturum yönetimi için cookie desteği
- **RESTful API**: Modern API mimarisi

### Local Storage
- **SharedPreferences**: ^2.3.2 - Yerel veri saklama
- **Path Provider**: ^2.1.4 - Dosya yolu yönetimi

### UI/UX
- **Lottie**: ^3.3.1 - Animasyon desteği
- **Image Picker**: ^1.0.7 - Fotoğraf seçimi
- **Dotted Border**: ^3.1.0 - Özel border tasarımları
- **Flutter Inner Shadow**: ^0.0.1 - Gölge efektleri

### Internationalization
- **Flutter Localizations**: Çoklu dil desteği
- **Intl**: ^0.20.2 - Uluslararasılaştırma

## 📁 Proje Yapısı

```
lib/
├── app.dart                    # Ana uygulama widget'ı
├── main.dart                   # Uygulama giriş noktası
├── config/                     # Konfigürasyon dosyaları
│   └── routes/                 # Route yönetimi
├── core/                       # Temel sistem bileşenleri
│   ├── constants/              # Uygulama sabitleri
│   ├── localization/           # Yerelleştirme yardımcıları
│   ├── network/                # Ağ katmanı
│   ├── providers/              # Global provider'lar
│   ├── storage/                # Veri saklama
│   ├── theme/                  # Tema yapılandırması
│   └── utils/                  # Yardımcı fonksiyonlar
├── features/                   # Özellik bazlı modüller
│   ├── auth/                   # Kimlik doğrulama
│   │   ├── data/               # Veri katmanı
│   │   ├── domain/             # İş mantığı
│   │   └── presentation/       # UI katmanı
│   ├── home/                   # Ana sayfa
│   ├── profile/                # Profil yönetimi
│   └── splash/                 # Splash ekranı
├── generated/                  # Otomatik oluşturulan dosyalar
├── l10n/                       # Yerelleştirme dosyaları
└── shared/                     # Paylaşılan bileşenler
    ├── model/                  # Ortak modeller
    ├── ui/                     # Ortak UI bileşenleri
    └── widgets/                # Yeniden kullanılabilir widget'lar
```

## 🚀 Kurulum

### Gereksinimler
- Flutter SDK (^3.8.1)
- Dart SDK
- Android Studio / VS Code
- Git

### Adımlar

1. **Projeyi klonlayın:**
```bash
git clone <repository-url>
cd shartflix
```

2. **Bağımlılıkları yükleyin:**
```bash
flutter pub get
```

3. **Uygulamayı çalıştırın:**
```bash
flutter run
```

## 📱 Platform Desteği

- ✅ **Android**: Tam destek
- ✅ **iOS**: Tam destek
- ✅ **Web**: Tam destek
- ✅ **Windows**: Tam destek
- ✅ **macOS**: Tam destek
- ✅ **Linux**: Tam destek

## 🔧 Geliştirme

### Kod Yapısı
- **Clean Architecture**: Katmanlı mimari
- **Feature-based**: Özellik bazlı organizasyon
- **SOLID Principles**: Temiz kod prensipleri
- **Repository Pattern**: Veri erişim katmanı

### State Management
```dart
// Provider kullanımı
final authProvider = StateNotifierProvider<AuthViewModel, AuthState>(
  (ref) => AuthViewModel(...),
);
```

### API Entegrasyonu
```dart
// API çağrısı örneği
final response = await dioClient.get('/movie/list');
```

## 🎨 Tema ve Tasarım

### Renk Paleti
- **Primary**: #0175C2 (Mavi)
- **Secondary**: Material Design 3 renkleri
- **Dark Mode**: Tam destek

### Tipografi
- **Font Family**: System default
- **Responsive Text**: Ekran boyutuna uyumlu

## 🌍 Yerelleştirme

### Desteklenen Diller
- 🇹🇷 **Türkçe** (tr)
- 🇺🇸 **İngilizce** (en)

### Yeni Dil Ekleme
1. `lib/l10n/` klasörüne yeni `.arb` dosyası ekleyin
2. `app.dart` dosyasında `supportedLocales` listesine ekleyin
3. Uygulamayı yeniden derleyin

## 📊 API Endpoints

### Kimlik Doğrulama
- `POST /user/login` - Giriş yapma
- `POST /user/register` - Kayıt olma
- `GET /user/profile` - Profil bilgileri
- `POST /user/upload_photo` - Fotoğraf yükleme

### Film İşlemleri
- `GET /movie/list` - Film listesi
- `GET /movie/favorites` - Favori filmler

## 🧪 Test

```bash
# Unit testleri çalıştır
flutter test

# Widget testleri çalıştır
flutter test test/widget_test.dart
```

## 📦 Build

### Android APK
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 🤝 Katkıda Bulunma

1. Fork yapın
2. Feature branch oluşturun (`git checkout -b feature/amazing-feature`)
3. Commit yapın (`git commit -m 'Add amazing feature'`)
4. Push yapın (`git push origin feature/amazing-feature`)
5. Pull Request oluşturun

## 📄 Lisans

Bu proje özel bir projedir. Tüm hakları saklıdır.

## 👥 Geliştirici

**Shartflix Development Team**

## 📞 İletişim

- **E-posta**: [developer@shartflix.com]
- **Website**: [https://shartflix.com]

---

⭐ **Bu projeyi beğendiyseniz yıldız vermeyi unutmayın!**
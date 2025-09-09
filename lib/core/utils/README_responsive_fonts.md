# Responsive Font Scaling Sistemi

Bu sistem, Flutter uygulamanızda font boyutlarının ekran boyutuna göre otomatik olarak ayarlanmasını sağlar.

## Özellikler

- ✅ Ekran genişliği ve yüksekliğine göre otomatik font scaling
- ✅ Minimum ve maksimum scaling faktörleri ile sınırlama
- ✅ Farklı ekran boyutları için özel scaling faktörleri
- ✅ Kolay kullanım için hazır widget'lar
- ✅ Mevcut AppTextStyles ile uyumlu

## Kullanım

### 1. ResponsiveText Widget'ı

```dart
ResponsiveText(
  'Bu metin ekran boyutuna göre ölçeklenir',
  style: AppTextStyles.body1,
)
```

### 2. Responsive Text Styles

```dart
Text(
  'Başlık',
  style: AppTextStyles.h1Responsive(context),
)
```

### 3. Özel Scaling Faktörleri

```dart
ResponsiveText(
  'Özel ölçeklendirme',
  style: AppTextStyles.body1,
  smallScreenFactor: 0.8,    // Küçük ekranlarda %80
  mediumScreenFactor: 1.0,   // Orta ekranlarda %100
  largeScreenFactor: 1.2,    // Büyük ekranlarda %120
  extraLargeScreenFactor: 1.4, // Çok büyük ekranlarda %140
)
```

### 4. Hazır Widget'lar

```dart
ResponsiveHeading1('H1 Başlık')
ResponsiveHeading2('H2 Başlık')
ResponsiveBodyText('Gövde metni')
ResponsiveCaption('Caption metni')
ResponsiveButtonText('Buton metni')
```

## Ekran Boyutu Kategorileri

- **Small**: ≤ 360px genişlik
- **Medium**: 361-414px genişlik  
- **Large**: 415-767px genişlik
- **Extra Large**: ≥ 768px genişlik

## Scaling Faktörleri

- **Minimum**: 0.8 (küçük ekranlar için)
- **Maksimum**: 1.3 (büyük ekranlar için)
- **Varsayılan**: Ekran boyutuna göre otomatik hesaplama

## Örnek Kullanım Senaryoları

### Film Kartı
```dart
Card(
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ResponsiveText(
          'Film Adı',
          style: AppTextStyles.movieTitle,
        ),
        ResponsiveText(
          '2023 • 2h 30m • Aksiyon',
          style: AppTextStyles.movieSubtitle,
        ),
        ResponsiveText(
          'Film açıklaması...',
          style: AppTextStyles.movieDescription,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  ),
)
```

### Buton
```dart
ElevatedButton(
  onPressed: () {},
  child: ResponsiveButtonText(
    'Kaydet',
    isLarge: true,
  ),
)
```

### Profil Sayfası
```dart
Column(
  children: [
    ResponsiveText(
      'Kullanıcı Adı',
      style: AppTextStyles.profileName,
    ),
    ResponsiveText(
      'user@example.com',
      style: AppTextStyles.profileEmail,
    ),
  ],
)
```

## Demo Sayfası

Responsive text sistemini test etmek için `ResponsiveTextDemo` widget'ını kullanabilirsiniz:

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => ResponsiveTextDemo(),
  ),
);
```

## Avantajlar

1. **Otomatik Uyum**: Font boyutları ekran boyutuna göre otomatik ayarlanır
2. **Tutarlılık**: Tüm uygulama boyunca tutarlı font scaling
3. **Esneklik**: Özel scaling faktörleri ile ince ayar yapabilme
4. **Kolay Kullanım**: Mevcut kod yapısını bozmadan entegrasyon
5. **Performans**: Hafif ve hızlı çalışma

## Notlar

- Sistem, iPhone X (375x812) boyutunu referans alır
- Scaling faktörleri 0.8 ile 1.3 arasında sınırlıdır
- ResponsiveText widget'ı, mevcut Text widget'ının tüm özelliklerini destekler
- Özel scaling faktörleri belirtilmezse, otomatik hesaplama kullanılır

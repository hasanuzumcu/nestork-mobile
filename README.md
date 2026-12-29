# Nestork – Yapay Zeka Destekli Taşınmaz Değerleme Mobil Uygulaması

**Nestork**, [Nestork Backend API](https://github.com/hasanuzumcu/nestork-backend) ile haberleşen, kullanıcıların konut bilgilerini girerek yapay zeka destekli piyasa değeri tahmini ve SHAP tabanlı faktör analizi almasını sağlayan çapraz platform (iOS / Android / Web) mobil uygulamasıdır.

## Ekran Görüntüleri

<p align="center">
  <img src="screenshots/form.heic" alt="Taşınmaz Bilgi Formu" width="260" />
  <img src="screenshots/result.heic" alt="Fiyat Tahmini ve SHAP Analizi" width="260" />
  <img src="screenshots/dark_mode.heic" alt="Gece Modu" width="260" />
</p>

## Özellikler

- **Dinamik Konum Seçimi:** Türkiye'nin 81 ili ve büyükşehirler için dinamik ilçe seçimi.
- **Kapsamlı Taşınmaz Formu:** Net m², oda/banyo sayısı, bina yaşı, bulunduğu kat, toplam kat ve ek donanımlar (balkon, otopark, asansör, site içi) için doğrulamalı giriş alanları.
- **Görsel Etki Analizi (XAI):** Tahmini piyasa değerinin yanı sıra her özelliğin fiyata olan pozitif ve negatif etkisini TL bazında ve ilerleme çubuklarıyla gösteren sonuç kartı.
- **Modern Arayüz & Tema Desteği:** Material 3 tasarım dili, açılış ekranı (Splash Screen) ve Ayarlar sekmesinden anlık değiştirilebilen Gece/Gündüz (Dark/Light) modu.

## Kullanılan Teknolojiler

- **Framework & Dil:** Flutter, Dart
- **Ağ İletişimi:** `http` paketi (REST API / JSON)
- **Arayüz:** Material 3

## Kurulum ve Çalıştırma

1. Öncelikle [nestork-backend](https://github.com/hasanuzumcu/nestork-backend) servisini yerel makinenizde çalıştırın (`http://127.0.0.1:8000`).
2. Repoyu klonlayın:

```bash
git clone [https://github.com/hasanuzumcu/nestork-mobile.git](https://github.com/hasanuzumcu/nestork-mobile.git)
cd nestork-mobile
```

3. `lib/main.dart` dosyasındaki `apiBaseUrl` değişkenini backend adresinize göre güncelleyin (yerel test için `http://127.0.0.1:8000`, fiziksel cihaz için bilgisayarınızın yerel IP adresi).
4. Bağımlılıkları yükleyip uygulamayı başlatın:

```bash
flutter pub get
flutter run
```
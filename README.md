# İlkYuva - Mini Hayvan Sahiplendirme ve Katalog Uygulaması 🐾

Bu proje, Flutter ile geliştirilmiş temel seviye bir mobil katalog ve sahiplendirme simülasyonu uygulamasıdır. Kullanıcıların sahiplendirilmeyi bekleyen evcil hayvanları keşfetmesini, detaylı bilgilerini incelemesini, anlık arama/filtreleme yapmasını ve sahiplenme başvurularını yönetmesini sağlar.

---

## 📱 Proje Özellikleri

- **Keşfet & Katalog Ekranı:** `GridView.builder` ile kart tabanlı modern hayvan vitrini ve dinamik banner.
- **Canlı Arama / Filtreleme:** İsim veya türe (Kedi, Köpek, Kuş vb.) göre anlık arama yapabilen `TextField` yapısı.
- **Detay Sayfası & Veri Taşıma:** `Navigator.push` ve Model nesnesi ile sağlık/aşı durumu, sahip iletişim bilgileri ve detaylı açıklamaların görüntülenmesi.
- **Başvuru / Sepet Yönetimi:** Sahiplenme başvurusu ekleme, `ListView.builder` ile listeleme ve listeden başvuru kaldırma (`setState`).
- **Boş Durum (Empty State):** Başvuru olmadığında kullanıcıyı bilgilendiren özel arayüz tasarımı.
- **Temiz Mimari:** Sadece saf `material.dart` kullanılarak oluşturulmuş modüler klasörleme yapısı (`models/`, `screens/`, `data/`).

---

## 🛠️ Kullanılan Teknolojiler ve Ortam

- **Framework:** Flutter (3.x / Güncel Stable)
- **Programlama Dili:** Dart
- **UI Kütüphanesi:** Flutter Material Design (Saf `material.dart`, ekstra paket kullanılmamıştır)
- **Geliştirme Ortamı:** Visual Studio Code & Android Studio Emulator

---

## 🚀 Projeyi Yerel Ortamda Çalıştırma Adımları

Projeyi bilgisayarınızda çalıştırmak için aşağıdaki adımları takip edebilirsiniz:

1. **Repoyu Klonlayın:**

  `` git clone [https://github.com/KULLANICI_ADIN/ilkyuva_app.git](https://github.com/KULLANICI_ADIN/ilkyuva_app.git)``
  `` cd ilkyuva_app``

2. **Gerekli Paketleri Yükleyin:**

``flutter pub get``

3. **Uygulamayı Emülatörde veya Tarayıcıda Başlatın:**

``flutter run``
(Web üzerinden çalıştırmak için: flutter run -d web-server --web-port 8080)

**📂 Proje Klasör Yapısı**

```lib/
├── data/
│   └── mock_data.dart        # Mock veri listeleri
├── models/
│   └── pet_model.dart        # Pet veri sınıfı
├── screens/
│   ├── home_screen.dart      # Keşfet & Arama ekranı
│   ├── detail_screen.dart    # Hayvan detay sayfası
│   └── adoptions_screen.dart # Başvurularım ekranı
└── main.dart                 # Uygulama başlangıç noktası```
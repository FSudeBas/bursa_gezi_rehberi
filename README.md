# Bursa Gezi Rehberi

Uludağ Üniversitesi – Yönetim Bilişim Sistemleri 3. sınıf  
Mobil Programlama dersi kapsamında geliştirilmiş bir gezi rehberi uygulaması.

Uygulama Flutter (Dart) ile geliştirilmiştir. Kullanıcı tercihleri Firebase Firestore üzerinde kalıcı olarak saklanır.  
Harita/navigasyon kısmı Google Maps uygulamasını `url_launcher` ile **URL üzerinden açarak** çalışır.

---

## Proje Videosu (YouTube)
- https://youtu.be/Oj4e6lrzhSk

---

## Amaç ve Senaryo

### Bu uygulama kimin işine yarar?
- Bursa’da gezecek yer arayan öğrenciler, turistler ve “hızlıca rota çıkarayım” diyen kullanıcılar
- Kısa zamanda kendi tercihlerine göre kişiselleştirilmiş rota oluşturmak isteyen herkes

### Hangi problemi çözer?
- Kullanıcıyı uzun metinlere boğmadan **görsel + kısa açıklama + beğen/ele etkileşimi** ile hızlı seçim yaptırır.
- Sadece beğenilen mekanlardan **kişiselleştirilmiş Final Rota** oluşturur.
- “Gidildi” işaretleriyle rotanın takibini kolaylaştırır.
- Tercihleri Firestore’a kaydederek uygulama kapanıp açılsa bile **kayıp yaşanmasını engeller**.

### Nerede ve nasıl kullanılır?
- Bursa içinde gezi planlarken telefondan kullanılır.
- Akış:
  1) Semtleri keşfet → semtleri rotaya ekle  
  2) Seçilen semtler için gezilecek yerleri gör  
  3) Mekanları beğen / ele  
  4) Final rota ekranında (isteğe bağlı) konuma göre sırala  
  5) Haritada Aç ile Google Maps’te navigasyon başlat

---

## Özellikler
- Semt listesi ve semt detay ekranı
- “Gezi Rotam” listesi (ekle/sil/temizle)
- Önerilen semt sıralaması
- Gezilecek yerler ekranında like/dislike
- Final rota: sadece beğenilen yerler + “Gidildi” takibi
- Konuma göre (yakın → uzak) sıralama
- Google Maps’e çok duraklı rota gönderme (durak limiti ile stabil)
- Firebase/Firestore ile kalıcı kayıt:
  - Seçilen semtler
  - Beğenilen / elenen mekanlar
  - “Gidildi” işaretleri
  - Opsiyonel başlangıç adresi

> Not: Bu projede Google Maps SDK / API Key kullanılmamıştır.  
> Harita açma işlemi `url_launcher` ile Google Maps uygulamasını URL ile açar.

---

## Kullanılan Teknolojiler
- Flutter (Dart)
- Visual Studio Code
- Firebase Firestore
- Paketler: `geolocator`, `url_launcher` (ve projedeki diğer bağımlılıklar)

---

## Firestore Kullanımı (Detaylı)
Bu projede kullanıcı tercihleri Firestore’da **doküman tabanlı** olarak tutulur.

- Uygulama açılırken ilgili kullanıcıya ait doküman Firestore’dan okunur ve uygulama state’i oluşturulur.
- Kullanıcı bir mekan için **beğendim / beğenmedim** yaptığında bu seçim Firestore’daki dokümana yazılır.
- Kullanıcı bir yeri **“Gidildi”** işaretlediğinde bu bilgi Firestore’da güncellenir.
- Kullanıcı opsiyonel olarak **başlangıç adresi** girerse bu da Firestore’a kaydedilir.
- Böylece uygulama kapanıp açıldığında kullanıcı kaldığı yerden devam eder.

> Özet: Uygulama state’i sadece RAM’de değil, Firestore’da da saklanır.

---

## Konum İzni
- Konuma göre sıralama için cihaz/emülatörde konum izni verilmelidir.
- Emülatörde örnek: Android Emulator → **Extended Controls → Location → Set Location**

---

## Ekran Akışı (Kısaca)
- Açılış → Semtleri Keşfet
- Semt Detay → “Gezi rotana ekle”
- Gezi Rotam → “Gezi rotamı oluştur”
- Önerilen Rota → “Gezilecek yerleri göster”
- Gitmek İstediklerin → like/dislike → “Final rotanı oluştur”
- Final Rota → konuma göre sırala → “Haritada Aç” (Google Maps)

---

## Proje Yapısı (lib klasörü)
- `main.dart`: Uygulama başlangıcı, MaterialApp kurulumu ve ilk ekran yönlendirmeleri.
- `semtler_screen.dart`: “Semtleri Keşfet” ekranı; semtleri kart halinde listeler.
- `semt_detay_screen.dart`: Semt detay ekranı; semt bilgisi + “Gezi rotana ekle” butonu.
- `rota_data.dart`: Seçilen semt listesini tutar (ekle/sil/temizle).
- `rota_screen.dart`: “Gezi Rotam” ekranı; seçilen semtler listelenir, yönetilir.
- `rota_oneri_screen.dart`: Önerilen rota ekranı; semtleri öncelik mantığıyla sıralı gösterir.
- `yerler_screen.dart`: “Gitmek İstediklerin” ekranı; mekan kartları + like/dislike.
- `gezilecek_yer_data.dart`: Mekanların sabit veri kaynağı: isim, açıklama, görsel ve koordinatlar.
- `tercih_data.dart`: Like/dislike/gidildi/startAddress state yönetimi ve ekranların güncellenmesi.
- `firestore_service.dart`: Firestore’a yazma/okuma katmanı; tercihleri kalıcı hale getirir.
- `final_rota_screen.dart`: Final rota ekranı; sadece beğenilen yerleri listeler, “gidildi” takibi yapar, GPS ile mesafeye göre sıralar ve Google Maps’e rota gönderir.

---

## API / Key Durumu
- Bu projede harita için Google Maps SDK veya API Key kullanılmamıştır.
- Dış navigasyon Google Maps uygulamasına URL ile yönlendirme şeklindedir (`url_launcher`).
- Bu nedenle `.env` veya gizli bir API anahtarı paylaşımı gerekmemektedir.

---

## Notlar
- Google Maps çok duraklı URL’lerde bazen karışabildiği için durak sayısına limit uygulanmıştır.
- Uygulama hedefi: kısa, görsel odaklı, etkileşimle kişiselleşen bir gezi rotası üretmek.

---

## Kurulum ve Çalıştırma

### Gereksinimler
- Flutter SDK
- Android Studio (Android SDK) veya bir Android cihaz/emülatör
- Firebase projesi + Firestore (proje içinde konfigüre edilmiştir)

### 1) Bağımlılıkları indir ve çalıştır
```bash
flutter pub get
flutter run

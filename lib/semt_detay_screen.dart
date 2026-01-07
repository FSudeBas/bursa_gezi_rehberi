import 'package:flutter/material.dart';
import 'rota_data.dart';
import 'rota_screen.dart';

class SemtDetayScreen extends StatelessWidget {
  final String semtAdi;

  const SemtDetayScreen({
    super.key,
    required this.semtAdi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(
        title: Text(semtAdi),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// FOTOĞRAF
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  _semtResim(semtAdi),
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              /// BAŞLIK
              Text(
                semtAdi,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              /// AÇIKLAMA
              Text(
                _semtAciklama(semtAdi),
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 30),

              /// 🔥 GEZİ ROTASINA EKLE
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    rotaData.add(semtAdi);

                    // Beyaz arka plan + koyu yeşil yazı (okunaklı)
                    ScaffoldMessenger.of(context).clearSnackBars();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.white,
                        behavior: SnackBarBehavior.floating,
                        elevation: 4,
                        margin: const EdgeInsets.all(16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        content: Text(
                          '$semtAdi gezi rotana eklendi 🌿',
                          style: TextStyle(
                            color: Colors.green.shade900,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        duration: const Duration(seconds: 2),
                      ),
                    );

                    // Listeyi göster
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RotaScreen()),
                    );
                  },
                  icon: const Icon(Icons.add_location_alt),
                  label: const Text('GEZİ ROTANA EKLE'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white, // yazı + ikon rengi
                    textStyle: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// FOTOĞRAF SEÇİMİ
  String _semtResim(String semt) {
    switch (semt) {
      case 'Osmangazi':
        return 'assets/osmangazi.jpg';
      case 'Nilüfer':
        return 'assets/nilufer.jpg';
      case 'Yıldırım':
        return 'assets/yildirim.jpg';
      case 'Mudanya':
        return 'assets/mudanya.jpg';
      case 'Gemlik':
        return 'assets/gemlik.jpg';
      case 'İnegöl':
        return 'assets/inegol.jpg';
      case 'Karacabey':
        return 'assets/karacabey.jpg';
      case 'Mustafakemalpaşa':
        return 'assets/mustafakemalpasa.jpg';
      default:
        return 'assets/ulucami.jpg';
    }
  }

  /// AÇIKLAMA
  String _semtAciklama(String semt) {
    switch (semt) {
      case 'Osmangazi':
        return 'Osmangazi, Bursa’nın tarihi ve kültürel merkezidir. '
            'Ulu Cami, Koza Han ve Tophane gibi önemli yapıları barındırır. '
            'Tarihi çarşıları, hanları ve eşsiz şehir manzarasıyla Bursa’yı keşfetmek isteyenler için güçlü bir başlangıç noktasıdır.';
      case 'Nilüfer':
        return 'Nilüfer, modern yaşam alanları, parkları ve sosyal hayatıyla öne çıkar. '
            'Kafeler, yürüyüş alanları ve etkinlik mekanları sayesinde özellikle genç ve dinamik bir atmosfere sahiptir.';
      case 'Yıldırım':
        return 'Yıldırım, Osmanlı dönemine ait tarihi yapılarıyla bilinir. '
            'Geleneksel mahalle dokusu ve köklü geçmişiyle Bursa’nın tarihini yakından hissetmek isteyenler için önemli bir duraktır.';
      case 'Mudanya':
        return 'Mudanya, Marmara Denizi kıyısında yer alan sahil ilçesidir. '
            'Tarihi evleri, sahil yürüyüş yolları ve balık restoranlarıyla özellikle hafta sonları çok tercih edilir.';
      case 'Gemlik':
        return 'Gemlik, Marmara Denizi kıyısında yer alan bir sahil ilçesidir. '
            'Sahil şeridi, plajları ve deniz manzarasıyla yaz aylarında yoğun ilgi görür.';
      case 'İnegöl':
        return 'İnegöl, köftesi ve mobilya üretimiyle ünlüdür. '
            'Doğal alanları ve gelişmiş şehir yapısıyla hem üretim hem de yaşam merkezi konumundadır.';
      case 'Karacabey':
        return 'Karacabey, longoz ormanları ve doğal güzellikleriyle dikkat çeker. '
            'Şehir hayatından uzaklaşıp doğayla baş başa kalmak isteyenler için çok güzel bir rota sunar.';
      case 'Mustafakemalpaşa':
        return 'Mustafakemalpaşa, şelaleleri, yaylaları ve doğal alanlarıyla doğa severlerin dikkatini çeker. '
            'Günübirlik kaçamaklar için ideal seçeneklerden biridir.';
      default:
        return 'Bu semt hakkında bilgi yakında eklenecektir.';
    }
  }
}

import 'package:flutter/material.dart';
import 'gezilecek_yer_data.dart';
import 'tercih_data.dart';

class SonRotaScreen extends StatelessWidget {
  final List<String> semtler; // kullanıcının seçtiği semtler

  const SonRotaScreen({
    super.key,
    required this.semtler,
  });

  @override
  Widget build(BuildContext context) {
    // 1) Önce seçilen semtlerdeki yerleri al
    final tumYerler = gezilecekYerler.where((y) => semtler.contains(y.semt)).toList();

    // 2) Sadece LIKE atılanları al (dokunulmamış/dislike dahil değil)
    final begenilenler = tumYerler.where((y) => tercihData.isLiked(y.id)).toList();

    // 3) Basit rota mantığı: semte göre grupla ve sırala (istersen sonra geliştiririz)
    begenilenler.sort((a, b) {
      final semtKarsilastir = a.semt.compareTo(b.semt);
      if (semtKarsilastir != 0) return semtKarsilastir;
      return a.ad.compareTo(b.ad);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Son Rotan'),
        centerTitle: true,
      ),
      body: begenilenler.isEmpty
          ? const Center(
              child: Text(
                'Henüz beğenilen yer yok.\n“Gitmek İstediklerin” ekranında like at 💚',
                textAlign: TextAlign.center,
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: begenilenler.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final y = begenilenler[i];

                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // semt etiketi
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: Colors.green.withValues(alpha: 0.35)),
                              color: Colors.white,
                            ),
                            child: Text(
                              y.semt,
                              style: const TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // foto
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.asset(
                            y.imageAsset,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 10),

                        // başlık
                        Text(
                          y.ad,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),

                        // kısa açıklama
                        Text(
                          y.aciklama,
                          style: const TextStyle(
                            height: 1.45,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

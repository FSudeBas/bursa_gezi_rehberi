import 'package:flutter/material.dart';
import 'gezilecek_yer_data.dart';
import 'tercih_data.dart';

class RotaSonucScreen extends StatelessWidget {
  final List<String> semtler; // kullanıcının seçtiği semtler

  const RotaSonucScreen({
    super.key,
    required this.semtler,
  });

  // Semtleri bizim “öncelik” sıramıza göre dizer (senin önceki mantıkla aynı)
  List<String> _semtSirala(List<String> secimler) {
    const oncelik = [
      'Osmangazi',
      'Nilüfer',
      'Yıldırım',
      'Mudanya',
      'Gemlik',
      'İnegöl',
      'Karacabey',
      'Mustafakemalpaşa',
      'İznik',
    ];

    final sirali = <String>[];
    for (final s in oncelik) {
      if (secimler.contains(s)) sirali.add(s);
    }
    for (final s in secimler) {
      if (!sirali.contains(s)) sirali.add(s);
    }
    return sirali;
  }

  @override
  Widget build(BuildContext context) {
    // SADECE like atılanlar
    final likedYerler = gezilecekYerler
        .where((y) => semtler.contains(y.semt) && tercihData.isLiked(y.id))
        .toList();

    // Semt önceliğine göre gruplayıp sıraya dizelim
    final semtSirasi = _semtSirala(semtler);
    final rota = <GezilecekYer>[];
    for (final semt in semtSirasi) {
      rota.addAll(likedYerler.where((y) => y.semt == semt));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(
        title: const Text('Rotan Hazır'),
        centerTitle: true,
      ),
      body: rota.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'Henüz “Beğendim” dediğin bir yer yok.\n'
                  'Geri dönüp birkaç yer beğen, sonra rotayı oluşturalım 💚',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: rota.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final y = rota[index];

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
                        // Üst satır: sıra numarası + semt etiketi
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundColor:
                                  Colors.green.withValues(alpha: 0.12),
                              child: Text(
                                '${index + 1}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: Colors.green.withValues(alpha: 0.35),
                                ),
                                color: Colors.white,
                              ),
                              child: Text(
                                y.semt,
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // Foto
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.asset(
                            y.imageAsset,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Başlık
                        Text(
                          y.ad,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),

                        const SizedBox(height: 6),

                        // Açıklama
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

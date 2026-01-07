import 'package:flutter/material.dart';
import 'yerler_screen.dart';

class RotaOneriScreen extends StatelessWidget {
  final List<String> secilenler;

  const RotaOneriScreen({
    super.key,
    required this.secilenler,
  });

  // Demo: Bursa için basit bir “öncelik sırası”
  List<String> _demoSirala(List<String> secimler) {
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
    final rotaSirasi = _demoSirala(secilenler);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Önerilen Rota'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Seçtiklerin',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: secilenler
                  .map(
                    (s) => Chip(
                      label: Text(s),
                      side: BorderSide(color: Colors.green.withValues(alpha: 0.6)),
                      backgroundColor: Colors.white,
                    ),
                  )
                  .toList(),
            ),

            const SizedBox(height: 12),

            Text(
              'Seçtiğin semtlerde nerelere gitmek istersin?',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black.withValues(alpha: 0.7),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),

            /// ✅ OKUNAKLI BUTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.place_outlined),
                label: const Text('GEZİLECEK YERLERİ GÖSTER'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white, // ikon + yazı beyaz
                  textStyle: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                    letterSpacing: 0.2,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => YerlerScreen(semtler: secilenler),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),
            Divider(color: Colors.black.withValues(alpha: 0.08)),
            const SizedBox(height: 10),

            const Text(
              'Rota sırası',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: ListView.separated(
                itemCount: rotaSirasi.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final semt = rotaSirasi[index];
                  return Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.green.withValues(alpha: 0.12),
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      title: Text(
                        semt,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

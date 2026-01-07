import 'package:flutter/material.dart';

class RotaOlusturScreen extends StatelessWidget {
  final List<String> secilenSemtler;

  const RotaOlusturScreen({
    super.key,
    required this.secilenSemtler,
  });

  @override
  Widget build(BuildContext context) {
    final onerilen = _onerilenSira(secilenSemtler);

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
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: secilenSemtler
                  .map(
                    (s) => Chip(
                      label: Text(s),
                      side: BorderSide(color: Colors.green.withValues(alpha: 0.4)),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 10),
            const Text(
              'Rota sırası (demo)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.separated(
                itemCount: onerilen.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final semt = onerilen[index];
                  return Card(
                    elevation: 1.5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.green.withValues(alpha: 0.15),
                        child: Text('${index + 1}'),
                      ),
                      title: Text(
                        semt,
                        style: const TextStyle(
                          fontSize: 16,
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

  // Şimdilik basit “demo algoritma”:
  // Bursa’da mantıklı bir şehir içi sıraya yakın sabit bir öncelik listesi.
  List<String> _onerilenSira(List<String> secilenler) {
    const oncelik = [
      'Osmangazi',
      'Yıldırım',
      'Nilüfer',
      'Mudanya',
      'Gemlik',
      'İznik',
      'İnegöl',
      'Karacabey',
      'Mustafakemalpaşa',
    ];

    final sonuc = <String>[];

    for (final s in oncelik) {
      if (secilenler.contains(s)) sonuc.add(s);
    }

    // Öncelik listesinde olmayan bir şey seçildiyse sona ekle
    for (final s in secilenler) {
      if (!sonuc.contains(s)) sonuc.add(s);
    }

    return sonuc;
  }
}

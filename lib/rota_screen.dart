import 'package:flutter/material.dart';
import 'rota_data.dart';
import 'rota_oneri_screen.dart';

class RotaScreen extends StatelessWidget {
  const RotaScreen({super.key});

  void _showMiniInfo(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.white,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        content: Text(
          msg,
          style: TextStyle(
            color: Colors.green.shade800,
            fontWeight: FontWeight.w600,
          ),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: rotaData,
      builder: (context, _) {
        final secilenler = rotaData.semtler;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Gezi Rotam'),
            centerTitle: true,
            actions: [
              if (secilenler.isNotEmpty)
                IconButton(
                  tooltip: 'Temizle',
                  onPressed: () => rotaData.clear(),
                  icon: const Icon(Icons.delete_outline),
                ),
            ],
          ),
          body: secilenler.isEmpty
              ? const Center(
                  child: Text(
                    'Henüz rota eklenmedi.\nBir semte girip "Gezi rotana ekle"ye bas ✨',
                    textAlign: TextAlign.center,
                  ),
                )
              : Column(
                  children: [
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: secilenler.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final semt = secilenler[index];
                          return Card(
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ListTile(
                              title: Text(
                                semt,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              trailing: IconButton(
                                tooltip: 'Kaldır',
                                icon: const Icon(Icons.close),
                                onPressed: () => rotaData.remove(semt),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.alt_route),
                          label: const Text('GEZİ ROTAMI OLUŞTUR'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: () {
                            if (secilenler.length < 2) {
                              _showMiniInfo(context, 'Rota için en az 2 semt seçmelisin 🌿');
                              return;
                            }

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => RotaOneriScreen(
                                  secilenler: List<String>.from(secilenler),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}

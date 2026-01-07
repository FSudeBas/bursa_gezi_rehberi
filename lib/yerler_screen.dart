import 'package:flutter/material.dart';
import 'gezilecek_yer_data.dart';
import 'tercih_data.dart';
import 'final_rota_screen.dart';

class YerlerScreen extends StatelessWidget {
  final List<String> semtler;

  const YerlerScreen({super.key, required this.semtler});

  @override
  Widget build(BuildContext context) {
    final yerler = gezilecekYerler.where((y) => semtler.contains(y.semt)).toList()
      ..shuffle();

    return AnimatedBuilder(
      animation: tercihData,
      builder: (context, _) {
        final likedYerler = gezilecekYerler.where((y) => tercihData.isLiked(y.id)).toList();

        return Scaffold(
          backgroundColor: const Color(0xFFF6F7F9),
          appBar: AppBar(
            title: const Text('Gitmek İstediklerin'),
            centerTitle: true,
          ),

          bottomNavigationBar: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.route),
                label: const Text('FİNAL ROTANI OLUŞTUR'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.green.withValues(alpha: 0.35),
                  disabledForegroundColor: Colors.white.withValues(alpha: 0.85),
                  textStyle: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: likedYerler.isEmpty
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => RotaFinalScreen(semtSirasi: semtler),
                          ),
                        );
                      },
              ),
            ),
          ),

          body: yerler.isEmpty
              ? const Center(
                  child: Text(
                    'Bu semtler için yer listesi henüz yok.\nBirazdan ekleyeceğiz ✨',
                    textAlign: TextAlign.center,
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: yerler.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final y = yerler[i];
                    final liked = tercihData.isLiked(y.id);
                    final disliked = tercihData.isDisliked(y.id);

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
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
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
                            ),
                            const SizedBox(height: 10),

                            ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Image.asset(
                                y.imageAsset,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 12),

                            Text(
                              y.ad,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),

                            Text(
                              y.aciklama,
                              style: const TextStyle(
                                height: 1.45,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 10),

                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      tercihData.like(y.id);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          backgroundColor: Colors.white,
                                          content: Text(
                                            '"${y.ad}" beğenildi 💚',
                                            style: const TextStyle(
                                              color: Colors.green,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          duration: const Duration(milliseconds: 900),
                                        ),
                                      );
                                    },
                                    icon: Icon(
                                      Icons.thumb_up_alt_rounded,
                                      color: liked ? Colors.green : Colors.black54,
                                    ),
                                    label: Text(
                                      'Beğendim',
                                      style: TextStyle(
                                        color: liked ? Colors.green : Colors.black87,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      tercihData.dislike(y.id);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          backgroundColor: Colors.white,
                                          content: Text(
                                            '"${y.ad}" elendi 🫧',
                                            style: const TextStyle(
                                              color: Colors.green,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          duration: const Duration(milliseconds: 900),
                                        ),
                                      );
                                    },
                                    icon: Icon(
                                      Icons.thumb_down_alt_rounded,
                                      color: disliked ? Colors.green : Colors.black54,
                                    ),
                                    label: Text(
                                      'Beğenmedim',
                                      style: TextStyle(
                                        color: disliked ? Colors.green : Colors.black87,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}

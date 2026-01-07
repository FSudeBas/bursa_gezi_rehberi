import 'package:flutter/material.dart';
import 'semt_detay_screen.dart';

class SemtlerScreen extends StatelessWidget {
  const SemtlerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final semtler = [
      {'ad': 'Osmangazi', 'icon': Icons.account_balance},
      {'ad': 'Nilüfer', 'icon': Icons.park},
      {'ad': 'Yıldırım', 'icon': Icons.apartment},
      {'ad': 'Mudanya', 'icon': Icons.waves},
      {'ad': 'Gemlik', 'icon': Icons.directions_boat},
      {'ad': 'İnegöl', 'icon': Icons.restaurant},
      {'ad': 'Karacabey', 'icon': Icons.agriculture},
      {'ad': 'Mustafakemalpaşa', 'icon': Icons.terrain},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bursa Semtleri'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: semtler.length,
        itemBuilder: (context, index) {
          final semt = semtler[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.green.withValues(alpha: 0.15),
                  child: Icon(
                    semt['icon'] as IconData,
                    color: Colors.green,
                  ),
                ),
                title: Text(
                  semt['ad'] as String,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SemtDetayScreen(
                        semtAdi: semt['ad'] as String,
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

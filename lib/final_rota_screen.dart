import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

import 'gezilecek_yer_data.dart';
import 'tercih_data.dart';
import 'rota_data.dart';

class RotaFinalScreen extends StatefulWidget {
  /// Eğer istersen semtleri bu sıraya göre düzenler.
  /// Göndermezsen kendi varsayılan önceliğini kullanır.
  final List<String>? semtSirasi;

  const RotaFinalScreen({super.key, this.semtSirasi});

  @override
  State<RotaFinalScreen> createState() => _RotaFinalScreenState();
}

class _RotaFinalScreenState extends State<RotaFinalScreen> {
  late final TextEditingController _addressController;

  Position? _currentPos;
  bool _locLoading = false;
  String? _locError;

  /// Konuma göre sırala açık/kapalı
  bool _sortByDistance = true;

  // Google Maps URL ile “çok durak” bazen karışabiliyor.
  // Güvenli olsun diye max durak sayısını sınırlıyoruz.
  static const int _maxStopsForMaps = 10; // destination dahil (origin hariç)

  // Varsayılan semt sıralama önceliği
  static const _defaultSemtOncelik = <String>[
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

  int _semtIndex(String semt) {
    final liste = widget.semtSirasi ?? _defaultSemtOncelik;
    final i = liste.indexOf(semt);
    return i == -1 ? 999 : i;
  }

  @override
  void initState() {
    super.initState();
    _addressController = TextEditingController(text: tercihData.startAddress);
    _refreshLocation(); // sayfa açılınca konumu dene
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  // -------------------- KONUM (GPS) --------------------

  LocationSettings _locationSettings() {
    if (kIsWeb) {
      return const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 0,
      );
    }

    if (defaultTargetPlatform == TargetPlatform.android) {
      return AndroidSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 0,
      );
    }

    if (defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS) {
      return AppleSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 0,
      );
    }

    return const LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 0,
    );
  }

  Future<bool> _ensureLocationReady() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _locError =
            'Konum servisi kapalı. (Emülatörde Location açıp “Set Location” yap.)';
      });
      return false;
    }

    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.denied) {
      setState(() => _locError = 'Konum izni reddedildi.');
      return false;
    }
    if (perm == LocationPermission.deniedForever) {
      setState(() =>
          _locError = 'Konum izni kalıcı reddedildi. Ayarlardan açmalısın.');
      return false;
    }

    return true;
  }

  Future<void> _refreshLocation() async {
    if (_locLoading) return;

    setState(() {
      _locLoading = true;
      _locError = null;
    });

    try {
      final ok = await _ensureLocationReady();
      if (!ok) return;

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: _locationSettings(),
      );

      setState(() {
        _currentPos = pos;
      });
    } catch (e) {
      setState(() {
        _locError = 'Konum alınamadı: $e';
      });
    } finally {
      if (mounted) {
        setState(() => _locLoading = false);
      }
    }
  }

  double _distanceTo(GezilecekYer y) {
    final pos = _currentPos;
    final lat = y.lat;
    final lng = y.lng;

    if (!_sortByDistance || pos == null || lat == null || lng == null) {
      return double.infinity;
    }

    return Geolocator.distanceBetween(
      pos.latitude,
      pos.longitude,
      lat,
      lng,
    );
  }

  String _formatMeters(double m) {
    if (m.isInfinite) return '';
    if (m < 1000) return '${m.toStringAsFixed(0)} m';
    return '${(m / 1000).toStringAsFixed(1)} km';
  }

  // -------------------- MAPS --------------------

  // Daha stabil olsun diye mekan adı+semt üzerinden gönderiyoruz.
  String _mapsQueryFor(GezilecekYer y) {
    return Uri.encodeComponent('${y.ad}, ${y.semt}, Bursa, Türkiye');
  }

  String _originParamForMaps(String typedAddress) {
    final originText = typedAddress.trim();

    // Kullanıcı yazdıysa onu kullan
    if (originText.isNotEmpty) {
      return '&origin=${Uri.encodeComponent('$originText, Bursa, Türkiye')}';
    }

    // Yazmadıysa GPS varsa koordinatla origin ver (daha net)
    final pos = _currentPos;
    if (pos != null) {
      return '&origin=${Uri.encodeComponent('${pos.latitude},${pos.longitude}')}';
    }

    // Hiçbiri yoksa boş bırak (Maps “mevcut konum” yapmaya çalışır)
    return '';
  }

  Future<void> _haritadaAc({
    required List<GezilecekYer> yerler,
    required String originAddress,
  }) async {
    if (yerler.isEmpty) return;

    // Kalanları (en yakın -> en uzak) garanti sıralayalım
    final sorted = [...yerler];
    if (_sortByDistance && _currentPos != null) {
      sorted.sort((a, b) => _distanceTo(a).compareTo(_distanceTo(b)));
    }

    // Limit koruması
    if (sorted.length > _maxStopsForMaps && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Google Maps çok durakta karışabiliyor. İlk $_maxStopsForMaps yer gösteriliyor.',
          ),
        ),
      );
      sorted.removeRange(_maxStopsForMaps, sorted.length);
    }

    final queries = sorted.map(_mapsQueryFor).toList();
    final originParam = _originParamForMaps(originAddress);

    Uri uri;
    if (queries.length == 1) {
      uri = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=${queries.first}',
      );
    } else {
      final destination = queries.last;
      final waypoints = queries.sublist(0, queries.length - 1).join('|');

      uri = Uri.parse(
        'https://www.google.com/maps/dir/?api=1'
        '$originParam'
        '&destination=$destination'
        '&waypoints=$waypoints'
        '&travelmode=driving',
      );
    }

    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harita açılamadı.')),
      );
    }
  }

  // -------------------- RESET --------------------

  Future<void> _yeniRotaBaslat() async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Yeni rota başlatılsın mı?',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w800,
            fontSize: 18,
          ),
        ),
        content: const Text(
          '• Seçilen semtler\n'
          '• Like/Dislike\n'
          '• Gidildi işaretleri\n'
          '• Başlangıç adresi\n\n'
          'Hepsi sıfırlanacak.',
          style: TextStyle(
            color: Colors.black87,
            height: 1.35,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            style: TextButton.styleFrom(
              foregroundColor: Colors.black87,
              textStyle: const TextStyle(fontWeight: FontWeight.w800),
            ),
            child: const Text('Vazgeç'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green.shade700,
              foregroundColor: Colors.white,
              textStyle: const TextStyle(fontWeight: FontWeight.w900),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Sıfırla'),
          ),
        ],
      ),
    );

    if (result == true) {
      await tercihData.resetAll();
      rotaData.clear(); // semtleri de boşaltır (Firestore’a boş yazar)
      _addressController.text = '';

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Yeni rota için tüm seçimler sıfırlandı ✅')),
        );
      }
    }
  }

  // -------------------- UI --------------------

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: tercihData,
      builder: (context, _) {
        final likedIds = tercihData.likedIds;

        final likedYerler = gezilecekYerler
            .where((y) => likedIds.contains(y.id))
            .toList();

        // gidilmedi üstte, gidildi altta + (açıksa) mesafeye göre
        likedYerler.sort((a, b) {
          final av = tercihData.isVisited(a.id);
          final bv = tercihData.isVisited(b.id);
          if (av != bv) return av ? 1 : -1;

          if (_sortByDistance && _currentPos != null) {
            return _distanceTo(a).compareTo(_distanceTo(b));
          }

          final sa = _semtIndex(a.semt);
          final sb = _semtIndex(b.semt);
          if (sa != sb) return sa.compareTo(sb);
          return a.ad.compareTo(b.ad);
        });

        final kalanYerler =
            likedYerler.where((y) => !tercihData.isVisited(y.id)).toList();

        return Scaffold(
          backgroundColor: const Color(0xFFF6F7F9),
          appBar: AppBar(
            title: const Text('Final Rotan'),
            centerTitle: true,
            actions: [
              IconButton(
                tooltip: 'Konumu yenile',
                icon: _locLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.my_location),
                onPressed: _locLoading ? null : _refreshLocation,
              ),
              IconButton(
                tooltip: 'Yeni rota başlat',
                icon: const Icon(Icons.restart_alt),
                onPressed: _yeniRotaBaslat,
              ),
            ],
          ),
          bottomNavigationBar: likedYerler.isEmpty
              ? null
              : Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: SizedBox(
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: kalanYerler.isEmpty
                          ? () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Tüm yerler “Gidildi”. Kalan yer yok 🙂'),
                                ),
                              );
                            }
                          : () => _haritadaAc(
                                yerler: kalanYerler,
                                originAddress: _addressController.text,
                              ),
                      icon: const Icon(Icons.map_outlined),
                      label: FittedBox(
                       fit: BoxFit.scaleDown,
                       child: Text(
                        kalanYerler.isEmpty
                            ? 'HARİTADA AÇ'
                            : 'HARİTADA AÇ (${kalanYerler.length} kalan)',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                           ),
                         ),
                      ),
                       style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ),
          body: likedYerler.isEmpty
              ? const Center(
                  child: Text(
                    'Henüz beğenilen yer yok.\n'
                    'Gitmek İstediklerin ekranında 👍 basınca burada görünecek ✨',
                    textAlign: TextAlign.center,
                  ),
                )
              : Column(
                  children: [
                    // Adres kaydetme alanı (opsiyonel)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _addressController,
                              decoration: InputDecoration(
                                hintText: 'Başlangıç adresi (opsiyonel)',
                                prefixIcon: const Icon(Icons.place_outlined),
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          SizedBox(
                            height: 52,
                            child: ElevatedButton(
                              onPressed: () {
                                tercihData.setStartAddress(_addressController.text);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Adres kaydedildi ✅')),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green.shade700,
                                foregroundColor: Colors.white,
                                elevation: 1,
                                textStyle: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 18),
                              ),
                              child: const Text('Kaydet'),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Konuma göre sırala toggle + hata
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Switch(
                                value: _sortByDistance,
                                onChanged: (v) {
                                  setState(() => _sortByDistance = v);
                                  if (v && _currentPos == null) {
                                    _refreshLocation();
                                  }
                                },
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  'Konuma göre sırala (en yakın → en uzak)',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                          if (_locError != null)
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                _locError!,
                                style: const TextStyle(
                                  color: Colors.redAccent,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: likedYerler.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, i) {
                          final y = likedYerler[i];
                          final gidildi = tercihData.isVisited(y.id);

                          final d = _distanceTo(y);
                          final distanceText = (_sortByDistance && _currentPos != null)
                              ? _formatMeters(d)
                              : '';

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
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 16,
                                        backgroundColor:
                                            Colors.green.withValues(alpha: 0.12),
                                        child: Text(
                                          '${i + 1}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                            color: Colors.black87,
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
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      if (distanceText.isNotEmpty)
                                        Text(
                                          distanceText,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black54,
                                          ),
                                        ),
                                      const Spacer(),
                                      Row(
                                        children: [
                                          const Text(
                                            'Gidildi',
                                            style: TextStyle(fontWeight: FontWeight.w600),
                                          ),
                                          Checkbox(
                                            value: gidildi,
                                            onChanged: (v) {
                                              tercihData.setVisited(y.id, v ?? false);
                                            },
                                          ),
                                        ],
                                      ),
                                    ],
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
                                      fontWeight: FontWeight.w800,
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
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}

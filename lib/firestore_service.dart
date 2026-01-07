import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  FirestoreService._();
  static final instance = FirestoreService._();

  final _db = FirebaseFirestore.instance;

  /// Basit bir "tek kullanıcı/tek cihaz" yaklaşımı:
  /// Şimdilik tek bir dokümanda tutuyoruz.
  /// (İstersen sonra kullanıcı bazlı yaparız.)
  final String _docId = 'aktif';

  // -------------------- ROTA (semtler) --------------------

  Future<void> saveSemtler(List<String> semtler) async {
    await _db.collection('rota').doc(_docId).set(
      {
        'semtler': semtler,
        'updatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  Future<List<String>> loadSemtler() async {
    final snap = await _db.collection('rota').doc(_docId).get();
    final data = snap.data();
    if (data == null) return [];
    final raw = data['semtler'];
    if (raw is List) {
      return raw.map((e) => e.toString()).toList();
    }
    return [];
  }

  // -------------------- TERCIHLER (like/dislike) --------------------

  Future<void> saveTercihler({
    required List<String> likedIds,
    required List<String> dislikedIds,
  }) async {
    await _db.collection('tercihler').doc(_docId).set(
      {
        'likedIds': likedIds,
        'dislikedIds': dislikedIds,
        'updatedAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  Future<({List<String> likedIds, List<String> dislikedIds})> loadTercihler() async {
    final snap = await _db.collection('tercihler').doc(_docId).get();
    final data = snap.data();
    if (data == null) return (likedIds: <String>[], dislikedIds: <String>[]);

    final likedRaw = data['likedIds'];
    final dislikedRaw = data['dislikedIds'];

    final liked = (likedRaw is List) ? likedRaw.map((e) => e.toString()).toList() : <String>[];
    final disliked = (dislikedRaw is List) ? dislikedRaw.map((e) => e.toString()).toList() : <String>[];

    return (likedIds: liked, dislikedIds: disliked);
  }
}

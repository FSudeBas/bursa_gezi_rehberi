import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TercihData extends ChangeNotifier {
  static final DocumentReference<Map<String, dynamic>> _doc =
      FirebaseFirestore.instance.collection('appState').doc('demo');

  final Set<String> _liked = {};
  final Set<String> _disliked = {};
  final Set<String> _visited = {};

  String _startAddress = '';

  bool isLiked(String id) => _liked.contains(id);
  bool isDisliked(String id) => _disliked.contains(id);
  bool isVisited(String id) => _visited.contains(id);

  List<String> get likedIds => _liked.toList(growable: false);
  List<String> get dislikedIds => _disliked.toList(growable: false);
  List<String> get visitedIds => _visited.toList(growable: false);

  String get startAddress => _startAddress;

  Future<void> loadFromFirestore() async {
    try {
      final snap = await _doc.get();
      if (!snap.exists) return;

      final data = snap.data();
      if (data == null) return;

      List<String> toStringList(dynamic raw) {
        if (raw is! List) return <String>[];
        return raw
            .map((e) => e.toString().trim())
            .where((e) => e.isNotEmpty) // Firestore'da yanlışlıkla "" varsa temizler
            .toList();
      }

      final likedList = toStringList(data['liked']);
      final dislikedList = toStringList(data['disliked']);
      final visitedList = toStringList(data['visited']);

      _liked
        ..clear()
        ..addAll(likedList);

      _disliked
        ..clear()
        ..addAll(dislikedList);

      _visited
        ..clear()
        ..addAll(visitedList);

      _startAddress = (data['startAddress'] ?? '').toString();

      notifyListeners();
    } catch (e) {
      debugPrint('TercihData Firestore load error: $e');
    }
  }

  Future<void> _saveToFirestore() async {
    try {
      await _doc.set(
        {
          'liked': _liked.toList(),
          'disliked': _disliked.toList(),
          'visited': _visited.toList(),
          'startAddress': _startAddress,
        },
        SetOptions(merge: true),
      );
    } catch (e) {
      debugPrint('TercihData Firestore save error: $e');
    }
  }

  void like(String id) {
    _disliked.remove(id);
    _liked.add(id);

    // Eğer daha önce "gidildi" işaretliyse ve tekrar like'landıysa, gidildi kalsın/kalksın sen karar verirsin.
    // Ben "gidildi" kalsın istedim:
    // _visited.remove(id);

    notifyListeners();
    _saveToFirestore();
  }

  void dislike(String id) {
    _liked.remove(id);
    _disliked.add(id);

    // dislike olunca gidildi işaretini de kaldırmak daha mantıklı:
    _visited.remove(id);

    notifyListeners();
    _saveToFirestore();
  }

  void clearChoice(String id) {
    _liked.remove(id);
    _disliked.remove(id);
    _visited.remove(id);

    notifyListeners();
    _saveToFirestore();
  }

  void setVisited(String id, bool value) {
    if (value) {
      _visited.add(id);
    } else {
      _visited.remove(id);
    }
    notifyListeners();
    _saveToFirestore();
  }

  void setStartAddress(String address) {
    _startAddress = address.trim();
    notifyListeners();
    _saveToFirestore();
  }

  /// ✅ Kullanıcı "yeni rota başlatmak" isterse
  Future<void> resetAll() async {
    _liked.clear();
    _disliked.clear();
    _visited.clear();
    _startAddress = '';
    notifyListeners();
    await _saveToFirestore();
  }
}

/// ❗final değil: Firebase açıldıktan sonra main.dart içinde oluşturacağız
late final TercihData tercihData;

/// main.dart çağıracak
Future<void> initTercihData() async {
  tercihData = TercihData();
  await tercihData.loadFromFirestore();
}

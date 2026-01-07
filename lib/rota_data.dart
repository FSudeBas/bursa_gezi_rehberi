import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RotaData extends ChangeNotifier {
  static final DocumentReference<Map<String, dynamic>> _doc =
      FirebaseFirestore.instance.collection('appState').doc('demo');

  final List<String> _semtler = [];

  List<String> get semtler => List.unmodifiable(_semtler);

  Future<void> loadFromFirestore() async {
    try {
      final snap = await _doc.get();
      if (!snap.exists) return;

      final data = snap.data();
      if (data == null) return;

      final list = (data['semtler'] as List?) ?? [];
      _semtler
        ..clear()
        ..addAll(list.map((e) => e.toString()));

      notifyListeners();
    } catch (e) {
      debugPrint('RotaData Firestore load error: $e');
    }
  }

  Future<void> _saveToFirestore() async {
    try {
      await _doc.set(
        {'semtler': _semtler},
        SetOptions(merge: true),
      );
    } catch (e) {
      debugPrint('RotaData Firestore save error: $e');
    }
  }

  void add(String semt) {
    if (_semtler.contains(semt)) return;
    _semtler.add(semt);
    notifyListeners();
    _saveToFirestore();
  }

  void remove(String semt) {
    _semtler.remove(semt);
    notifyListeners();
    _saveToFirestore();
  }

  void clear() {
    _semtler.clear();
    notifyListeners();
    _saveToFirestore();
  }
}

// ❗final değil: Firebase açıldıktan sonra main.dart içinde oluşturacağız
late final RotaData rotaData;

// main.dart çağıracak
Future<void> initRotaData() async {
  rotaData = RotaData();
  await rotaData.loadFromFirestore();
}

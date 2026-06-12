import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/product.dart';

class FavoriteProvider with ChangeNotifier {
  List<Product> _favorites = [];
  List<Product> get favorites => _favorites;

  // 1. إضافة الـ getter المطلوب (favoriteCount)
  int get favoriteCount => _favorites.length;

  FavoriteProvider() {
    _initFirebase();
  }

  void _initFirebase() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('favorites')
          .snapshots()
          .listen((snapshot) {
        _favorites = snapshot.docs.map((doc) {
          final data = doc.data();
          return Product(
            id: doc.id,
            name: data['name'] ?? '',
            price: (data['price'] ?? 0).toDouble(),
            image: data['image'] ?? '',
            description: data['description'] ?? '',
            category: data['category'] ?? '',
          );
        }).toList();
        notifyListeners();
      });
    }
  }

  // 2. إضافة الدالة المطلوبة (isFavorite)
  bool isFavorite(Product product) {
    return _favorites.any((item) => item.name == product.name);
  }

  void toggleFavorite(Product product) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final docRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('favorites')
        .doc(product.name.hashCode.toString());

    if (isFavorite(product)) {
      await docRef.delete();
      _favorites.removeWhere((item) => item.name == product.name);
    } else {
      await docRef.set({
        'name': product.name,
        'price': product.price,
        'image': product.image,
        'description': product.description,
        'category': product.category,
      });
      _favorites.add(product);
    }
    notifyListeners();
  }
}

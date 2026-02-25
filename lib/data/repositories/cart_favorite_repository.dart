import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/models/cart_item.dart';

class UserRepository {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> userDoc(String userId) =>
      firestore.collection('users').doc(userId).collection('cart');

  CollectionReference<Map<String, dynamic>> favoritesDoc(String userId) =>
      firestore.collection('users').doc(userId).collection('favorites');

  // CART
  Future<void> addToCart(String userId, CartItem item) async {
    await userDoc(userId).doc(item.productId).set(item.toMap());
  }

  Future<void> removeFromCart(String userId, String productId) async {
    await userDoc(userId).doc(productId).delete();
  }

  Future<List<CartItem>> fetchCart(String userId) async {
    final snapshot = await userDoc(userId).get();
    return snapshot.docs.map((doc) => CartItem.fromMap(doc.data())).toList();
  }

  // FAVORITES
  Future<void> addToFavorites(String userId, String productId) async {
    await favoritesDoc(userId).doc(productId).set({'productId': productId});
  }

  Future<void> removeFromFavorites(String userId, String productId) async {
    await favoritesDoc(userId).doc(productId).delete();
  }

  Future<List<String>> fetchFavorites(String userId) async {
    final snapshot = await favoritesDoc(userId).get();
    return snapshot.docs.map((doc) => doc.id).toList();
  }
}
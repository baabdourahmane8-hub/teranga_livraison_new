import 'package:flutter/foundation.dart';

/*class FirestoreService {
  Future<void> createUser(Map<String, dynamic> data) async {
    // TODO: Firestore add user
  }

  Future<void> getCommandes() async {
    // TODO: Récupérer les commandes Firestore
  }
}
*/
import 'package:cloud_firestore/cloud_firestore.dart';
 
class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  //  Créer un utilisateur dans Firestore
  Future<void> createUser({
    required String uid,
    required String name,
    required String email,
    String role = 'client', // rôle par défaut
  }) async {
    try {
      await _db.collection('users').doc(uid).set({
        'name': name,
        'email': email,
        'role': role,
        'createdAt': FieldValue.serverTimestamp(),
      });
      debugPrint('Utilisateur enregistré avec succès dans Firestore !');
    } catch (e) {
      debugPrint('Erreur lors de la création de l’utilisateur : $e');
      rethrow;
    }
  }

  // 
  Future<List<Map<String, dynamic>>> getCommandes() async {
    try {
      final snapshot = await _db.collection('commandes').get();
      return snapshot.docs.map((doc) => doc.data()).toList();
    } catch (e) {
      debugPrint('Erreur lors de la récupération des commandes : $e');
      return [];
    }
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<List<Map<String, dynamic>>> fetchUsers() async {
    final currentUser = _auth.currentUser;

    final snapshot = await _firestore.collection('users').get();

    return snapshot.docs
        .where((doc) => doc.id != currentUser!.uid)
        .map((doc) => doc.data())
        .toList();
  }
}

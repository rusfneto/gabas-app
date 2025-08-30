import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/form_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> createForm(FormModel form) async {
    await _firestore.collection('forms').add(form.toFirestore());
  }

  Stream<List<FormModel>> getForms() {
    return _firestore.collection('forms').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => FormModel.fromFirestore(doc)).toList();
    });
  }
}

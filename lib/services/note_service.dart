import 'package:cloud_firestore/cloud_firestore.dart';

class NoteService {
  final _notes = FirebaseFirestore.instance.collection("notes");

  Future<void> addNote({
    required String title,
    required String description,
    required String userId,
  }) async {
    await _notes.add({
      "title": title,
      "description": description,
      "userId": userId,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteNote(String docId) async {
    await FirebaseFirestore.instance.collection("notes").doc(docId).delete();
  }

  Stream<QuerySnapshot> getNotes(String userId) {
    return _notes
        .where("userId", isEqualTo: userId)
        .orderBy("createdAt", descending: true)
        .snapshots();
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';

// LOGIC : all Firebase code lives in this file only.
final CollectionReference<Map<String, dynamic>> _goals = FirebaseFirestore
    .instance
    .collection('goals');

// LOGIC : saves a goal and returns its new document id (a String).
Future<String> insertGoal(Map<String, dynamic> goal) async {
  final doc = await _goals.add({
    'subject': goal['subject'],
    'hours': goal['hours'],
    'done': goal['done'] == true,
    'createdAt': DateTime.now().millisecondsSinceEpoch,
  });
  return doc.id;
}

// LOGIC : returns all saved goals as a list of Maps (oldest first).
Future<List<Map<String, dynamic>>> getGoals() async {
  final snapshot = await _goals.orderBy('createdAt').get();
  return snapshot.docs.map((doc) {
    final data = doc.data();
    return <String, dynamic>{
      'id': doc.id,
      'subject': data['subject'],
      'hours': data['hours'],
      'done': data['done'] == true,
    };
  }).toList();
}

// LOGIC : changes the done value of one goal.
Future<void> updateGoal(String id, bool done) async {
  await _goals.doc(id).update({'done': done});
}

// LOGIC : removes one goal.
Future<void> deleteGoal(String id) async {
  await _goals.doc(id).delete();
}

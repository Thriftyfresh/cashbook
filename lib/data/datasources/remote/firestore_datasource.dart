import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../domain/entities/rent_entry.dart';

class FirestoreDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'rent_entries';

  Future<void> addEntry(RentEntry entry) async {
    await _firestore.collection(_collection).add({
      'tenantName': entry.tenantName,
      'amount': entry.amount,
      'dateMillis': entry.date.millisecondsSinceEpoch,
      'description': entry.description,
    });
  }

  Future<List<RentEntry>> getAllEntries() async {
    final snapshot = await _firestore.collection(_collection).get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      return RentEntry(
        id: doc.id.hashCode,
        tenantName: data['tenantName'],
        amount: data['amount'].toDouble(),
        date: DateTime.fromMillisecondsSinceEpoch(data['dateMillis']),
        description: data['description'],
      );
    }).toList();
  }

  Future<void> updateEntry(RentEntry entry) async {
    final snapshot = await _firestore.collection(_collection)
        .where('tenantName', isEqualTo: entry.tenantName)
        .where('dateMillis', isEqualTo: entry.date.millisecondsSinceEpoch)
        .get();
    
    if (snapshot.docs.isNotEmpty) {
      await _firestore.collection(_collection).doc(snapshot.docs.first.id).update({
        'tenantName': entry.tenantName,
        'amount': entry.amount,
        'description': entry.description,
      });
    }
  }

  Future<void> deleteEntry(int id) async {
    final snapshot = await _firestore.collection(_collection).get();
    for (var doc in snapshot.docs) {
      if (doc.id.hashCode == id) {
        await _firestore.collection(_collection).doc(doc.id).delete();
        break;
      }
    }
  }

  Stream<List<RentEntry>> getEntriesStream() {
    return _firestore.collection(_collection).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return RentEntry(
          id: doc.id.hashCode,
          tenantName: data['tenantName'],
          amount: data['amount'].toDouble(),
          date: DateTime.fromMillisecondsSinceEpoch(data['dateMillis']),
          description: data['description'],
        );
      }).toList();
    });
  }
}
import '../../domain/entities/rent_entry.dart';
import '../../domain/entities/repositories/i_rent_repository.dart';
import '../datasources/remote/firestore_datasource.dart';

class CloudRentRepository implements IRentRepository {
  final FirestoreDataSource _firestoreDataSource;

  CloudRentRepository(this._firestoreDataSource);

  @override
  Future<void> addEntry(RentEntry entry) async {
    await _firestoreDataSource.addEntry(entry);
  }

  @override
  Future<List<RentEntry>> getAllEntries() async {
    return await _firestoreDataSource.getAllEntries();
  }

  @override
  Future<RentEntry?> getEntryById(int id) async {
    final entries = await _firestoreDataSource.getAllEntries();
    return entries.where((entry) => entry.id == id).firstOrNull;
  }

  @override
  Future<void> updateEntry(RentEntry entry) async {
    await _firestoreDataSource.updateEntry(entry);
  }

  @override
  Future<void> deleteEntry(int id) async {
    await _firestoreDataSource.deleteEntry(id);
  }

  Stream<List<RentEntry>> getEntriesStream() {
    return _firestoreDataSource.getEntriesStream();
  }
}
import '../../domain/entities/rent_entry.dart';
import '../../domain/entities/repositories/i_rent_repository.dart';
import '../datasources/local/repositories/rent_repository_impl.dart';
import '../datasources/remote/firestore_datasource.dart';

class HybridRentRepository implements IRentRepository {
  final RentRepositoryImpl _localRepository;
  final FirestoreDataSource _cloudDataSource;

  HybridRentRepository(this._localRepository, this._cloudDataSource);

  @override
  Future<void> addEntry(RentEntry entry) async {
    // Save locally first
    await _localRepository.addEntry(entry);
    // Then sync to cloud (ignore errors)
    try {
      await _cloudDataSource.addEntry(entry);
    } catch (e) {
      // Cloud sync failed, but local save succeeded
    }
  }

  @override
  Future<List<RentEntry>> getAllEntries() async {
    // Always return local data for speed
    return await _localRepository.getAllEntries();
  }

  @override
  Future<RentEntry?> getEntryById(int id) async {
    return await _localRepository.getEntryById(id);
  }

  @override
  Future<void> updateEntry(RentEntry entry) async {
    await _localRepository.updateEntry(entry);
    try {
      await _cloudDataSource.updateEntry(entry);
    } catch (e) {
      // Cloud sync failed
    }
  }

  @override
  Future<void> deleteEntry(int id) async {
    await _localRepository.deleteEntry(id);
    try {
      await _cloudDataSource.deleteEntry(id);
    } catch (e) {
      // Cloud sync failed
    }
  }

  Future<void> syncFromCloud() async {
    try {
      final cloudEntries = await _cloudDataSource.getAllEntries();
      // This is a simple sync - in production you'd want more sophisticated merging
      for (final entry in cloudEntries) {
        await _localRepository.addEntry(entry);
      }
    } catch (e) {
      // Cloud sync failed
    }
  }
}
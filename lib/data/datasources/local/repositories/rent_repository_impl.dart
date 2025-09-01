import '../../../../domain/entities/repositories/i_rent_repository.dart';
import '../../../../domain/entities/rent_entry.dart';
import '../app_database.dart';

class RentRepositoryImpl implements IRentRepository {
  final AppDatabase database;

  RentRepositoryImpl(this.database);

  @override
  Future<void> addEntry(RentEntry entry) async {
    final entity = RentEntryEntity.fromRentEntry(entry);
    await database.rentEntryDao.insertEntry(entity);
  }

  @override
  Future<List<RentEntry>> getAllEntries() async {
    final entities = await database.rentEntryDao.getAllEntries();
    return entities.map((e) => e.toRentEntry()).toList();
  }

  @override
  Future<RentEntry?> getEntryById(int id) async {
    final entity = await database.rentEntryDao.getEntryById(id);
    return entity?.toRentEntry();
  }

  @override
  Future<void> updateEntry(RentEntry entry) async {
    final entity = RentEntryEntity.fromRentEntry(entry);
    await database.rentEntryDao.updateEntry(entity);
  }

  @override
  Future<void> deleteEntry(int id) async {
    await database.rentEntryDao.deleteEntry(id);
  }
}
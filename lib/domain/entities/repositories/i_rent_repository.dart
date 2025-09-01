import '../rent_entry.dart';

// Abstract class acts as a contract.
// We will implement this in the Data layer.
abstract class IRentRepository {
  // Create
  Future<void> addEntry(RentEntry entry);

  // Read
  Future<List<RentEntry>> getAllEntries();
  Future<RentEntry?> getEntryById(int id);

  // Update
  Future<void> updateEntry(RentEntry entry);

  // Delete
  Future<void> deleteEntry(int id);
}

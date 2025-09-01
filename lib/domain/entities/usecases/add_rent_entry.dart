import '../repositories/i_rent_repository.dart';
import '../rent_entry.dart';

class AddRentEntry {
  final IRentRepository repository;

  AddRentEntry(this.repository);

  Future<void> call(RentEntry entry) async {
    await repository.addEntry(entry);
  }
}
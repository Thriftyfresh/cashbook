import '../repositories/i_rent_repository.dart';
import '../rent_entry.dart';

class UpdateRentEntry {
  final IRentRepository repository;

  UpdateRentEntry(this.repository);

  Future<void> call(RentEntry entry) async {
    await repository.updateEntry(entry);
  }
}

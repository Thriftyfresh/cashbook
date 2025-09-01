import '../repositories/i_rent_repository.dart';
import '../rent_entry.dart';

class GetAllEntries {
  final IRentRepository repository;

  GetAllEntries(this.repository);

  Future<List<RentEntry>> call() async {
    return await repository.getAllEntries();
  }
}
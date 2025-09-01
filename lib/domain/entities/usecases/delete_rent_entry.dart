import '../repositories/i_rent_repository.dart';

class DeleteRentEntry {
  final IRentRepository repository;

  DeleteRentEntry(this.repository);

  Future<void> call(int id) async {
    await repository.deleteEntry(id);
  }
}

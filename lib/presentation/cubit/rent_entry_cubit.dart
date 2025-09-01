import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/repositories/i_rent_repository.dart';
import '../../domain/entities/rent_entry.dart';
import 'rent_entry_state.dart';

class RentEntryCubit extends Cubit<RentEntryState> {
  final IRentRepository repository;

  RentEntryCubit(this.repository) : super(RentEntryInitial());

  Future<void> loadAllEntries() async {
    try {
      emit(RentEntryLoading());
      final entries = await repository.getAllEntries();
      emit(RentEntryLoaded(entries));
    } catch (e) {
      emit(RentEntryError(e.toString()));
    }
  }

  Future<void> addEntry(RentEntry entry) async {
    try {
      await repository.addEntry(entry);
      loadAllEntries();
    } catch (e) {
      emit(RentEntryError(e.toString()));
    }
  }

  Future<void> updateEntry(RentEntry entry) async {
    try {
      await repository.updateEntry(entry);
      loadAllEntries();
    } catch (e) {
      emit(RentEntryError(e.toString()));
    }
  }

  Future<void> deleteEntry(int id) async {
    try {
      await repository.deleteEntry(id);
      loadAllEntries();
    } catch (e) {
      emit(RentEntryError(e.toString()));
    }
  }
}

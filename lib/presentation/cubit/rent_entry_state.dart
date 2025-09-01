import 'package:equatable/equatable.dart';
import '../../domain/entities/rent_entry.dart';

abstract class RentEntryState extends Equatable {
  const RentEntryState();

  @override
  List<Object> get props => [];
}

class RentEntryInitial extends RentEntryState {}

class RentEntryLoading extends RentEntryState {}

class RentEntryLoaded extends RentEntryState {
  final List<RentEntry> entries;

  const RentEntryLoaded(this.entries);

  @override
  List<Object> get props => [entries];
}

class RentEntryError extends RentEntryState {
  final String message;

  const RentEntryError(this.message);

  @override
  List<Object> get props => [message];
}
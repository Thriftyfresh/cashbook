import 'dart:async';
import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import '../../../domain/entities/rent_entry.dart';

part 'app_database.g.dart';

@entity
class RentEntryEntity {
  @primaryKey
  final int? id;
  final String tenantName;
  final double amount;
  final int dateMillis;
  final String description;

  RentEntryEntity({
    this.id,
    required this.tenantName,
    required this.amount,
    required this.dateMillis,
    required this.description,
  });

  RentEntry toRentEntry() {
    return RentEntry(
      id: id,
      tenantName: tenantName,
      amount: amount,
      date: DateTime.fromMillisecondsSinceEpoch(dateMillis),
      description: description,
    );
  }

  static RentEntryEntity fromRentEntry(RentEntry entry) {
    return RentEntryEntity(
      id: entry.id,
      tenantName: entry.tenantName,
      amount: entry.amount,
      dateMillis: entry.date.millisecondsSinceEpoch,
      description: entry.description,
    );
  }
}

@dao
abstract class RentEntryDao {
  @Query('SELECT * FROM RentEntryEntity ORDER BY dateMillis DESC')
  Future<List<RentEntryEntity>> getAllEntries();

  @Query('SELECT * FROM RentEntryEntity WHERE id = :id')
  Future<RentEntryEntity?> getEntryById(int id);

  @insert
  Future<void> insertEntry(RentEntryEntity entry);

  @update
  Future<void> updateEntry(RentEntryEntity entry);

  @Query('DELETE FROM RentEntryEntity WHERE id = :id')
  Future<void> deleteEntry(int id);
}

@Database(version: 1, entities: [RentEntryEntity])
abstract class AppDatabase extends FloorDatabase {
  RentEntryDao get rentEntryDao;
}
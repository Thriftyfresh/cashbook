import 'package:get_it/get_it.dart';
import 'data/datasources/local/app_database.dart';
import 'data/datasources/local/repositories/rent_repository_impl.dart';
import 'data/datasources/remote/firestore_datasource.dart';
import 'data/repositories/cloud_rent_repository.dart';
import 'domain/entities/repositories/i_rent_repository.dart';
import 'presentation/cubit/rent_entry_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Database
  final database = await $FloorAppDatabase.databaseBuilder('app_database.db').build();
  sl.registerSingleton<AppDatabase>(database);

  // Data Sources
  sl.registerLazySingleton<FirestoreDataSource>(() => FirestoreDataSource());
  
  // Repository (Cloud)
  sl.registerLazySingleton<IRentRepository>(
    () => CloudRentRepository(sl()),
  );

  // Cubit
  sl.registerFactory(() => RentEntryCubit(sl()));
}

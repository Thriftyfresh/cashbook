import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'injection_container.dart' as di;
import 'presentation/cubit/pages/home_page.dart';
import 'presentation/cubit/rent_entry_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<RentEntryCubit>()..loadAllEntries(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Akbar Plaza Cashbook',
        theme: ThemeData.dark().copyWith(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
          textTheme: const TextTheme(
            headlineLarge: TextStyle(
              fontWeight: FontWeight.w300,
              letterSpacing: -0.5,
            ),
            headlineMedium: TextStyle(
              fontWeight: FontWeight.w400,
              letterSpacing: -0.25,
            ),
            titleLarge: TextStyle(
              fontWeight: FontWeight.w500,
              letterSpacing: 0,
            ),
            titleMedium: TextStyle(
              fontWeight: FontWeight.w500,
              letterSpacing: 0.15,
            ),
            bodyLarge: TextStyle(
              fontWeight: FontWeight.w400,
              letterSpacing: 0.5,
            ),
            bodyMedium: TextStyle(
              fontWeight: FontWeight.w400,
              letterSpacing: 0.25,
            ),
          ),
          cardTheme: CardThemeData(
            elevation: 12,
            shadowColor: Colors.deepPurple.withOpacity(0.3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          appBarTheme: AppBarTheme(
            elevation: 0,
            centerTitle: true,
            backgroundColor: Colors.deepPurple.shade600,
            titleTextStyle: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: Colors.white,
            ),
            iconTheme: const IconThemeData(color: Colors.white),
          ),
        ),
        home: const HomePage(),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'views/splash_screen.dart';

void main() async {
  // 1. Pastikan binding Flutter siap sebelum init plugin lain
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Inisialisasi Hive (Database Lokal)
  await Hive.initFlutter();
  
  // 3. Buka Box bernama 'userBox' (Harus sama dengan yg di HiveService)
  await Hive.openBox('userBox');
  await Hive.openBox('favoriteBox');

  // 4. Jalankan Aplikasi
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Hilangkan label Debug di pojok
      title: 'Restaurant App',
      theme: ThemeData(
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 255, 133, 4),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
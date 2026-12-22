import 'package:belajar_flutter_dua/meet_delapan/catatan_provider.dart';
import 'package:belajar_flutter_dua/meet_delapan/pages/daftar_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    // Provider dipasang di atas MaterialApp supaya bisa
    // diakses dari semua halaman.
    ChangeNotifierProvider(
      create: (_) => CatatanProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Belajar Flutter Dua',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const DaftarPage(),
      },
    );
  }
}

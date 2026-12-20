import 'package:belajar_flutter_dua/meet_tujuh/pages/daftar_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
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
      // home: HalamanUtama(),
      initialRoute: '/',
      routes: {
        '/':(_)=> const DaftarPage(),
      },
    );
  }
}

// =============================================================
// LANGKAH 5: HALAMAN DETAIL
// File: lib/pages/detail_page.dart
//
// SEBELUM: DetailPage(judul: ..., isi: ...)
// SESUDAH: DetailPage(catatan: c)  (satu object Catatan)
// =============================================================

import 'package:belajar_flutter_dua/meet_delapan/format_tanggal.dart';
import 'package:belajar_flutter_dua/meet_delapan/model/catatan.dart';
import 'package:flutter/material.dart';


/// Halaman detail: satu object Catatan diterima lewat constructor.
class DetailPage extends StatelessWidget {
  final Catatan catatan;

  const DetailPage({super.key, required this.catatan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(catatan.judul)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Dibuat: ${formatTanggal(catatan.dibuat)}',
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 16),
            Text(
              catatan.isi,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

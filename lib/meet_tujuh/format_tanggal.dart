// =============================================================
// LANGKAH 2: PACKAGE intl (format tanggal)
// File: lib/utils/format_tanggal.dart
//
// Persiapan (di terminal, di folder project):
//   flutter pub add intl
// Lalu restart penuh aplikasi (bukan hot reload).
// =============================================================

import 'package:intl/intl.dart';

// DateFormat mengubah DateTime menjadi teks yang mudah dibaca
final DateFormat _format = DateFormat('dd/MM/yyyy HH:mm');

/// Contoh hasil: 19/12/2026 14:30
String formatTanggal(DateTime d) => _format.format(d);

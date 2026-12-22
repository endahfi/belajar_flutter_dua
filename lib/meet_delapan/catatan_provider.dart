// =============================================================
// STATE MANAGEMENT: PROVIDER
// File: lib/meet_tujuh/provider/catatan_provider.dart
//
// SEBELUM: List<Catatan> disimpan di State milik DaftarPage,
//          lalu diubah dengan setState().
// SESUDAH: List<Catatan> disimpan di sini. Widget cukup
//          mendengarkan perubahan lewat context.watch().
// =============================================================

import 'package:belajar_flutter_dua/meet_delapan/model/catatan.dart';
import 'package:flutter/foundation.dart';


/// Menyimpan dan mengelola daftar catatan.
/// notifyListeners() memberi tahu semua widget yang sedang
/// "mendengarkan" agar membangun ulang tampilannya.
class CatatanProvider extends ChangeNotifier {
  final List<Catatan> _daftar = [
    Catatan(
      judul: 'Belajar Dart',
      isi: 'Variabel, fungsi, dan class.',
      dibuat: DateTime(2026, 12, 1, 8, 30),
    ),
    Catatan(
      judul: 'Belajar Flutter',
      isi: 'Widget, layout, dan navigasi.',
      dibuat: DateTime(2026, 12, 8, 19, 15),
    ),
  ];

  /// Daftar hanya bisa dibaca dari luar. Perubahan wajib lewat
  /// tambah, ubah, dan hapus supaya notifyListeners() selalu terpanggil.
  List<Catatan> get daftar => List.unmodifiable(_daftar);

  int get jumlah => _daftar.length;

  /// Create: menambah catatan baru.
  void tambah(Catatan c) {
    _daftar.add(c);
    notifyListeners();
  }

  /// Update: mengganti catatan pada indeks [i].
  void ubah(int i, Catatan c) {
    _daftar[i] = c;
    notifyListeners();
  }

  /// Delete: menghapus catatan pada indeks [i].
  void hapus(int i) {
    _daftar.removeAt(i);
    notifyListeners();
  }
}
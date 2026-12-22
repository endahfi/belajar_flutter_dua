// =============================================================
// LANGKAH 1: MODEL DATA
// File: lib/models/catatan.dart
//
// SEBELUM (Pertemuan 5): {'judul': 'Belajar Dart', 'isi': '...'}
// SESUDAH:               Catatan(judul: ..., isi: ..., dibuat: ...)
// =============================================================

/// Data satu catatan.
class Catatan {
  final String judul;
  final String isi;
  final DateTime dibuat;

  const Catatan({
    required this.judul,
    required this.isi,
    required this.dibuat,
  });

  /// Mengubah model menjadi Map (siap disimpan atau dikirim).
  Map<String, dynamic> toMap() {
    return {
      'judul': judul,
      'isi': isi,
      // tanggal diubah menjadi teks agar mudah disimpan
      'dibuat': dibuat.toIso8601String(),
    };
  }

  /// Membuat model dari Map.
  factory Catatan.fromMap(Map m) {
    return Catatan(
      judul: m['judul'],
      isi: m['isi'],
      dibuat: DateTime.parse(m['dibuat']),
    );
  }
}

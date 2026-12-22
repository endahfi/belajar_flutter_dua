// =============================================================
// LANGKAH 4: HALAMAN FORM (Tambah dan Edit, dengan validasi)
// File: lib/pages/form_page.dart
//
// SEBELUM: dua TextField dan pemeriksaan if (judul.isEmpty) return
// SESUDAH: Form + TextFormField + validator yang menampilkan pesan
//
// Satu form untuk dua mode:
//   awal == null  -> mode Tambah (kolom kosong)
//   awal terisi   -> mode Edit   (kolom terisi data lama)
// =============================================================

import 'package:belajar_flutter_dua/meet_delapan/catatan_provider.dart';
import 'package:belajar_flutter_dua/meet_delapan/model/catatan.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Form untuk menambah atau mengedit catatan, dengan validasi tiap kolom.
class FormPage extends StatefulWidget {
  final Catatan? awal;

  /// Posisi catatan di daftar (hanya terisi pada mode Edit).
  final int? indeks;

  const FormPage(this.awal, {this.indeks, super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  // kunci untuk memerintah Form dari luar (memanggil validate)
  late final GlobalKey<FormState> _kunci = GlobalKey<FormState>();

  late final TextEditingController _judul = TextEditingController();
  late final TextEditingController _isi = TextEditingController();

  // penanda mode: true bila ada data awal yang sedang diedit
  bool get _edit => widget.awal != null;

  // saat mode Edit, isi kolom dengan data lama
  @override
  void initState() {
    super.initState();
    final c = widget.awal;
    _judul.text = c?.judul ?? '';
    _isi.text = c?.isi ?? '';
  }

  @override
  void dispose() {
    _judul.dispose();
    _isi.dispose();
    super.dispose();
  }

  /// Validator judul: wajib diisi dan paling banyak 40 huruf.
  String? _cekJudul(String? v) {
    final teks = (v ?? '').trim();
    if (teks.isEmpty) {
      return 'Judul wajib diisi';
    }
    if (teks.length > 40) {
      return 'Judul maksimal 40 huruf';
    }
    return null;
  }

  /// Validator isi: minimal 3 huruf.
  String? _cekIsi(String? v) {
    if ((v ?? '').trim().length < 3) {
      return 'Isi minimal 3 huruf';
    }
    return null;
  }

  /// Memeriksa form; bila valid, simpan lewat CatatanProvider.
  /// Mode Edit mempertahankan tanggal dibuat yang lama.
  void _simpan() {
    if (_kunci.currentState!.validate()) {
      final c = Catatan(
        judul: _judul.text.trim(),
        isi: _isi.text.trim(),
        dibuat: widget.awal?.dibuat ?? DateTime.now(),
      );

      final provider = context.read<CatatanProvider>();
      if (_edit) {
        provider.ubah(widget.indeks!, c);
      } else {
        provider.tambah(c);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_edit ? 'Edit Catatan' : 'Tambah Catatan'),
      ),
      // SingleChildScrollView agar tidak overflow saat keyboard muncul
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _kunci,
          // pesan error muncul saat pengguna selesai mengisi kolom
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              TextFormField(
                controller: _judul,
                decoration: const InputDecoration(
                  labelText: 'Judul',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.title),
                ),
                validator: _cekJudul,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _isi,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Isi catatan',
                  border: OutlineInputBorder(),
                ),
                validator: _cekIsi,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _simpan,
                  child: Text(_edit ? 'Simpan perubahan' : 'Simpan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
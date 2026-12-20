import 'package:belajar_flutter_dua/meet_tujuh/format_tanggal.dart';
import 'package:belajar_flutter_dua/meet_tujuh/model/catatan.dart';
import 'package:flutter/material.dart';

import 'detail_page.dart';
import 'form_page.dart';

/// Halaman utama: daftar catatan.
class DaftarPage extends StatefulWidget {
  const DaftarPage({super.key});

  @override
  State<DaftarPage> createState() => _DaftarPageState();
}

class _DaftarPageState extends State<DaftarPage> {
  // data utama disimpan di sini sebagai state
  final List<Catatan> catatan = [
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

  /// Membuka form Tambah dan menunggu Catatan baru dikirim kembali.
  Future<void> tambah() async {
    final baru = await Navigator.push<Catatan>(
      context,
      MaterialPageRoute(
        builder: (_) => const FormPage(null),
      ),
    );

    if (baru != null) {
      setState(() => catatan.add(baru));
    }
  }

  /// Membuka form untuk Update data
  Future<void> ubah(int i) async {
    final hasil = await Navigator.push<Catatan>(
      context,
      MaterialPageRoute(
        builder: (_) => FormPage(catatan[i]),
      ),
    );

    if (hasil != null) {
      setState(() => catatan[i] = hasil);
    }
  }

  /// Delete menghapus catatan pada indeks i
  void hapus(int i) {
    setState(() => catatan.removeAt(i));
  }

  /// Menampilkan dialog konfirmasi hapus.
  /// Mengembalikan true bila pengguna memilih Hapus, selain itu false.
  Future<bool> konfirmasiHapus(
    BuildContext context,
    String judul,
  ) async {
    final hasil = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Apakah Anda yakin menghapus catatan?'),
        content: Text(
          'Catatan "$judul" akan dihapus dan tidak bisa dikembalikan.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx, false);
            },
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx, true);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    // hasil bisa null bila dialog ditutup di luar tombol
    return hasil == true;
  }

  // membuka catatan
  void _bukaDetail(Catatan c) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(catatan: c),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Catatan Saya'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: tambah,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: catatan.length,
        itemBuilder: (context, index) {
          final c = catatan[index];

          return Card(
            color: Colors.green.shade50,
            child: ListTile(
              title: Text(c.judul),
              subtitle: Text(
                '${c.isi}\n${formatTanggal(c.dibuat)}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              isThreeLine: true,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => ubah(index),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () async {
                      final yakin = await konfirmasiHapus(
                        context,
                        c.judul,
                      );
            
                      if (yakin && mounted) {
                        hapus(index);
                      }
                    },
                  ),
                ],
              ),
              onTap: () => _bukaDetail(c),
            ),
          );
        },
      ),
    );
  }
}

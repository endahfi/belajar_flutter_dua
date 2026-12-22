import 'package:belajar_flutter_dua/meet_delapan/catatan_provider.dart';
import 'package:belajar_flutter_dua/meet_delapan/format_tanggal.dart';
import 'package:belajar_flutter_dua/meet_delapan/model/catatan.dart';
import 'package:belajar_flutter_dua/meet_delapan/pages/detail_page.dart';
import 'package:belajar_flutter_dua/meet_delapan/pages/form_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


/// Halaman utama: daftar catatan.
/// Sekarang StatelessWidget, karena data tidak lagi disimpan di sini
/// melainkan di CatatanProvider.
class DaftarPage extends StatelessWidget {
  const DaftarPage({super.key});

  /// Membuka form Tambah. Penyimpanan dilakukan FormPage lewat provider.
  void _tambah(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FormPage(null)),
    );
  }

  /// Membuka form Edit untuk catatan pada indeks [i].
  void _ubah(BuildContext context, int i, Catatan c) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => FormPage(c, indeks: i)),
    );
  }

  /// Menampilkan dialog konfirmasi hapus.
  /// Mengembalikan true bila pengguna memilih Hapus, selain itu false.
  Future<bool> _konfirmasiHapus(BuildContext context, String judul) async {
    final hasil = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Apakah Anda yakin menghapus catatan?'),
        content: Text(
          'Catatan "$judul" akan dihapus dan tidak bisa dikembalikan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    // hasil bisa null bila dialog ditutup di luar tombol
    return hasil == true;
  }

  void _bukaDetail(BuildContext context, Catatan c) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailPage(catatan: c)),
    );
  }

  @override
  Widget build(BuildContext context) {
    // watch: build() dijalankan ulang setiap provider memanggil
    // notifyListeners().
    final daftar = context.watch<CatatanProvider>().daftar;

    return Scaffold(
      appBar: AppBar(title: const Text('Catatan Saya')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _tambah(context),
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: daftar.length,
        itemBuilder: (context, index) {
          final c = daftar[index];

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
                    onPressed: () => _ubah(context, index, c),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () async {
                      final yakin = await _konfirmasiHapus(context, c.judul);

                      // setelah await, pastikan widget masih terpasang
                      if (yakin && context.mounted) {
                        // read: dipakai di dalam fungsi/event,
                        // tidak membuat widget membangun ulang
                        context.read<CatatanProvider>().hapus(index);
                      }
                    },
                  ),
                ],
              ),
              onTap: () => _bukaDetail(context, c),
            ),
          );
        },
      ),
    );
  }
}
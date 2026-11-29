import 'package:flutter/material.dart';
import 'tombol_favorit.dart';

/// Kartu layanan yang dipakai ulang pada tujuan Layanan dan pada bagian
/// Layanan Favorit di tujuan Warga. Warna diambil dari tema aktif.
class KartuLayanan extends StatelessWidget {
  const KartuLayanan({
    super.key,
    required this.data,
    required this.onTap,
    this.subjudul,
  });

  final Map<String, String> data;
  final VoidCallback onTap;

  /// Teks pengganti subjudul; bila null dipakai nama dinas.
  final String? subjudul;

  @override
  Widget build(BuildContext context) {
    final nama = data['nama'] ?? 'Layanan';
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.article_outlined)),
        title: Text(nama),
        subtitle: Text(subjudul ?? data['dinas'] ?? '-'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TombolFavorit(namaLayanan: nama),
            const Icon(Icons.chevron_right),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}

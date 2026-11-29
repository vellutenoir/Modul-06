import 'package:flutter/material.dart';
class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Tentang Aplikasi')), body: Padding(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Icon(Icons.location_city, size: 56), const SizedBox(height: 16), Text('Nusantara Cerdas Mobile', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)), const SizedBox(height: 8), const Text('Purwarupa layanan warga Smart City untuk praktikum Pemrograman Perangkat Bergerak Lanjut Modul II, dilanjutkan dengan manajemen state Cubit dan tema terang/gelap pada Modul VI.')])));
}

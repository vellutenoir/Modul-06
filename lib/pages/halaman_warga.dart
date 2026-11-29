import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/favorit_cubit.dart';
import '../cubit/pengajuan_cubit.dart';
import '../navigation/app_routes.dart';
import '../widgets/judul_bagian.dart';
import '../widgets/kartu_layanan.dart';
import '../widgets/sakelar_mode_gelap.dart';
import 'halaman_layanan.dart';

class HalamanWarga extends StatelessWidget {
  const HalamanWarga({super.key});

  void _kirimSemua(BuildContext context) {
    final jumlah = context.read<PengajuanCubit>().kirimSemua();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$jumlah permohonan dikirim ke dinas terkait.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return ListView(padding: const EdgeInsets.all(16), children: [
      Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(children: [
            const CircleAvatar(radius: 32, child: Icon(Icons.person, size: 34)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Profil Warga',
                    style: tema.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                const Text('Nama: Warga Nusantara'),
                const Text('Status: Pengguna demo'),
              ]),
            ),
          ]),
        ),
      ),

      // Sakelar mode gelap memanggil ThemeCubit.
      const Card(child: SakelarModeGelap()),

      // ---------------- Keranjang Pengajuan ----------------
      const JudulBagian('Keranjang Pengajuan'),
      BlocBuilder<PengajuanCubit, PengajuanState>(
        builder: (context, state) {
          if (state.totalPengajuan == 0) {
            return const _KartuKosong(
              ikon: Icons.inbox_outlined,
              pesan: 'Belum ada layanan yang diajukan. Buka rincian layanan '
                  'lalu tekan Ajukan Permohonan.',
            );
          }
          return Column(children: [
            for (final nama in state.daftarLayanan)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.assignment_outlined),
                  title: Text(nama),
                  subtitle: Text(HalamanLayanan.bidangLayanan(nama)),
                  trailing: IconButton(
                    tooltip: 'Hapus dari pengajuan',
                    icon: const Icon(Icons.close),
                    onPressed: () => context.read<PengajuanCubit>().hapus(nama),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => _kirimSemua(context),
                icon: const Icon(Icons.send),
                label: Text('Kirim ${state.totalPengajuan} Permohonan Sekaligus'),
              ),
            ),
          ]);
        },
      ),

      // ---------------- Layanan Favorit ----------------
      const JudulBagian('Layanan Favorit'),
      BlocBuilder<FavoritCubit, Set<String>>(
        builder: (context, favorit) {
          if (favorit.isEmpty) {
            return const _KartuKosong(
              ikon: Icons.star_border_rounded,
              pesan: 'Belum ada layanan favorit. Tekan ikon bintang pada '
                  'tujuan Layanan untuk menandainya.',
            );
          }
          return Column(children: [
            for (final nama in favorit)
              if (HalamanLayanan.cariLayanan(nama) case final data?)
                KartuLayanan(
                  data: data,
                  subjudul: 'Bidang ${HalamanLayanan.bidangLayanan(nama)} • ${data['dinas']}',
                  onTap: () => HalamanLayanan.bukaDetail(context, data),
                ),
          ]);
        },
      ),

      // ---------------- Riwayat Laporan (fitur Modul II) ----------------
      const JudulBagian('Riwayat Laporan'),
      const Card(child: ListTile(leading: Icon(Icons.report_outlined), title: Text('Lampu jalan tidak menyala'), subtitle: Text('Status: Dalam pemeriksaan'))),
      const Card(child: ListTile(leading: Icon(Icons.water_drop_outlined), title: Text('Saluran air tersumbat'), subtitle: Text('Status: Selesai'))),
      const SizedBox(height: 12),
      FilledButton.icon(onPressed: () => Navigator.pushNamed(context, AppRoutes.riwayat), icon: const Icon(Icons.history), label: const Text('Buka Riwayat Laporan')),
    ]);
  }
}

class _KartuKosong extends StatelessWidget {
  const _KartuKosong({required this.ikon, required this.pesan});

  final IconData ikon;
  final String pesan;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Card(
      color: skema.surfaceContainerHighest,
      child: ListTile(
        leading: Icon(ikon, color: skema.onSurfaceVariant),
        title: Text(pesan, style: TextStyle(color: skema.onSurfaceVariant)),
      ),
    );
  }
}

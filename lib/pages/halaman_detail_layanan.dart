import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/pengajuan_cubit.dart';
import '../widgets/tombol_favorit.dart';

class HalamanDetailLayanan extends StatefulWidget {
  const HalamanDetailLayanan({super.key, required this.dataLayanan});
  final Map<String, String> dataLayanan;

  @override
  State<HalamanDetailLayanan> createState() => _HalamanDetailLayananState();
}

class _HalamanDetailLayananState extends State<HalamanDetailLayanan> {
  // State lokal: hanya penting bagi tombol di halaman ini, tidak perlu
  // diketahui halaman lain -> cukup setState(), tidak perlu Cubit.
  bool _sedangMengirim = false;

  Future<void> _ajukanPermohonan() async {
    if (_sedangMengirim) return; // cegah tekan berulang
    setState(() => _sedangMengirim = true);

    // Simulasi proses pengiriman ke server dinas.
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;

    final nama = widget.dataLayanan['nama'] ?? 'Layanan';
    final ditambahkan = context.read<PengajuanCubit>().tambah(nama);

    // Nilai balik tetap dikirim melalui Navigator.pop seperti Modul II.
    Navigator.pop(
      context,
      ditambahkan
          ? 'Permohonan $nama masuk ke keranjang pengajuan.'
          : 'Permohonan $nama sudah ada di keranjang pengajuan.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final data = widget.dataLayanan;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rincian Layanan'),
        actions: [TombolFavorit(namaLayanan: data['nama'] ?? 'Layanan')],
      ),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Icon(Icons.assignment, size: 56, color: tema.colorScheme.primary),
        const SizedBox(height: 16),
        Text(
          data['nama'] ?? 'Layanan',
          style: tema.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        _baris(context, Icons.account_balance, 'Dinas penanggung jawab', data['dinas'] ?? '-'),
        _baris(context, Icons.access_time, 'Jam operasional', data['jam'] ?? '-'),
        _baris(context, Icons.info_outline, 'Keterangan', data['keterangan'] ?? '-'),
        const SizedBox(height: 24),
        FilledButton.icon(
          // onPressed null => tombol nonaktif selama proses berlangsung.
          onPressed: _sedangMengirim ? null : _ajukanPermohonan,
          icon: _sedangMengirim
              ? SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: tema.colorScheme.onSurface,
                  ),
                )
              : const Icon(Icons.send),
          label: Text(_sedangMengirim ? 'Mengirim permohonan...' : 'Ajukan Permohonan'),
        ),
      ]),
    );
  }

  Widget _baris(BuildContext context, IconData ikon, String judul, String isi) => Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(ikon),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(judul, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 4),
              Text(isi),
            ]),
          ),
        ]),
      );
}

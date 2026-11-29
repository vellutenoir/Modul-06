import 'package:flutter/material.dart';
import '../pages/halaman_beranda.dart';
import '../pages/halaman_layanan.dart';
import '../pages/halaman_warga.dart';
import '../widgets/ikon_warga_badge.dart';
import 'app_routes.dart';

/// Kerangka navigasi utama: NavigationBar (layar sempit), NavigationRail
/// (layar lebar >= 600 px logis), dan NavigationDrawer untuk menu pendukung.
class KerangkaNavigasi extends StatefulWidget {
  const KerangkaNavigasi({super.key});

  @override
  State<KerangkaNavigasi> createState() => _KerangkaNavigasiState();
}

class _KerangkaNavigasiState extends State<KerangkaNavigasi> {
  static const double batasLayarLebar = 600;

  // Indeks tujuan aktif adalah state lokal kerangka -> cukup setState().
  int indeks = 0;
  final List<Widget> _halaman = const [
    HalamanBeranda(),
    HalamanLayanan(),
    HalamanWarga(),
  ];
  final List<String> _judul = const ['Beranda', 'Layanan', 'Warga'];

  // Menu pendukung pada NavigationDrawer: (label, ikon, route).
  static const _menuSamping = [
    ('Pengaturan Kota', Icons.settings_outlined, AppRoutes.pengaturan),
    ('Tentang Aplikasi', Icons.info_outline, AppRoutes.tentang),
    ('Riwayat Laporan', Icons.history, AppRoutes.riwayat),
  ];

  void _pilihTujuan(int i) => setState(() => indeks = i);

  void _bukaMenuSamping(int i) {
    Navigator.pop(context); // tutup drawer terlebih dahulu
    Navigator.pushNamed(context, _menuSamping[i].$3);
  }

  @override
  Widget build(BuildContext context) {
    final layarLebar = MediaQuery.sizeOf(context).width >= batasLayarLebar;

    return Scaffold(
      appBar: AppBar(
        title: Text(_judul[indeks]),
        actions: [
          IconButton(
            tooltip: 'Uji route tidak terdaftar',
            icon: const Icon(Icons.bug_report_outlined),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.routeSalah),
          ),
        ],
      ),
      drawer: NavigationDrawer(
        selectedIndex: null,
        onDestinationSelected: _bukaMenuSamping,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 20, 16, 12),
            child: Text(
              'Nusantara Cerdas',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          for (final menu in _menuSamping)
            NavigationDrawerDestination(
              icon: Icon(menu.$2),
              label: Text(menu.$1),
            ),
        ],
      ),
      body: layarLebar
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: indeks,
                  onDestinationSelected: _pilihTujuan,
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: Text('Beranda'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.room_service_outlined),
                      selectedIcon: Icon(Icons.room_service),
                      label: Text('Layanan'),
                    ),
                    NavigationRailDestination(
                      icon: IkonWargaBadge(),
                      selectedIcon: IkonWargaBadge(terpilih: true),
                      label: Text('Warga'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: _halaman[indeks]),
              ],
            )
          : _halaman[indeks],
      bottomNavigationBar: layarLebar
          ? null
          : NavigationBar(
              selectedIndex: indeks,
              onDestinationSelected: _pilihTujuan,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Beranda',
                ),
                NavigationDestination(
                  icon: Icon(Icons.room_service_outlined),
                  selectedIcon: Icon(Icons.room_service),
                  label: 'Layanan',
                ),
                NavigationDestination(
                  icon: IkonWargaBadge(),
                  selectedIcon: IkonWargaBadge(terpilih: true),
                  label: 'Warga',
                ),
              ],
            ),
    );
  }
}

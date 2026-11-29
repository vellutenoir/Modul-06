# Soal 1 — Nusantara Cerdas Mobile (Modul VI: Manajemen State & Tema)

Lanjutan proyek `nusantara_cerdas_nav_nim` dari Modul II. Nama paket diganti menjadi `nusantara_cerdas_nav_707012400012`.

## Fitur yang ditambahkan pada Modul VI
- **FavoritCubit** (`Cubit<Set<String>>`): `tandai()` / `batalTandai()`. Bintang pada kartu layanan memakai `BlocSelector`, sedangkan daftar **Layanan Favorit** di tujuan Warga memakai `BlocBuilder`.
- **PengajuanCubit** (`PengajuanState` dengan turunan `totalPengajuan`): keranjang pengajuan berisi beberapa layanan, hapus per item, dan kirim sekaligus.
- **Badge** jumlah pengajuan pada ikon Warga (NavigationBar dan NavigationRail) memakai `BlocSelector`, sehingga hanya ikon itu yang dibangun ulang.
- **Ajukan Permohonan**: status `_sedangMengirim` disimpan lewat `setState()`. Selama proses, tombol menampilkan loading dan dinonaktifkan; setelah selesai layanan masuk ke PengajuanCubit, lalu `Navigator.pop(context, pesan)`.
- **ThemeCubit** + **AppTheme** (`ColorScheme.fromSeed`, seed tetap `0xFF175CD3`): `theme`, `darkTheme`, `themeMode`. Sakelar mode gelap ada di tujuan Warga (dan di Pengaturan Kota).
- Navigasi adaptif dipulihkan sesuai README Modul II: NavigationBar (< 600 px), NavigationRail (≥ 600 px), NavigationDrawer (Pengaturan, Tentang, Riwayat), tab bidang layanan, BottomAppBar + FAB di Riwayat, dan ikon bug untuk `onUnknownRoute`.

## Struktur `lib/`
```
lib/
├── main.dart                     MultiBlocProvider + BlocBuilder<ThemeCubit> + MaterialApp
├── cubit/  favorit_cubit.dart · pengajuan_cubit.dart · theme_cubit.dart
├── theme/  app_theme.dart
├── navigation/ app_routes.dart · kerangka_navigasi.dart
├── pages/  halaman_beranda/layanan/detail_layanan/warga/pengaturan/tentang/riwayat/tidak_ditemukan
└── widgets/ kartu_layanan · tombol_favorit · ikon_warga_badge · sakelar_mode_gelap · judul_bagian
```

## Menjalankan (VS Code / terminal)
```bash
cd nusantara_cerdas_nav_707012400012
flutter create .          # sekali saja: membuat folder platform (android/, ios/, dst.)
flutter pub get           # mengunduh flutter_bloc
flutter analyze
flutter test              # uji cubit + widget
flutter run -d chrome     # uji di Google Chrome (lebarkan > 600 px untuk NavigationRail)
flutter run               # pilih emulator / HP Android
```

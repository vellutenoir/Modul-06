import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusantara_cerdas_nav_707012400012/cubit/favorit_cubit.dart';
import 'package:nusantara_cerdas_nav_707012400012/cubit/pengajuan_cubit.dart';
import 'package:nusantara_cerdas_nav_707012400012/cubit/theme_cubit.dart';

void main() {
  group('FavoritCubit', () {
    test('tandai dan batalTandai mengubah kumpulan favorit', () {
      final cubit = FavoritCubit();
      cubit.tandai('Jadwal Imunisasi');
      cubit.tandai('Informasi Parkir');
      cubit.tandai('Jadwal Imunisasi'); // duplikat diabaikan
      expect(cubit.state, {'Jadwal Imunisasi', 'Informasi Parkir'});

      cubit.batalTandai('Jadwal Imunisasi');
      expect(cubit.state, {'Informasi Parkir'});
      cubit.close();
    });
  });

  group('PengajuanCubit', () {
    test('totalPengajuan mengikuti isi keranjang', () {
      final cubit = PengajuanCubit();
      expect(cubit.state.totalPengajuan, 0);
      expect(cubit.tambah('Izin Usaha Mikro'), isTrue);
      expect(cubit.tambah('Pendaftaran Puskesmas'), isTrue);
      expect(cubit.tambah('Izin Usaha Mikro'), isFalse);
      expect(cubit.state.totalPengajuan, 2);

      cubit.hapus('Izin Usaha Mikro');
      expect(cubit.state.totalPengajuan, 1);
      expect(cubit.kirimSemua(), 1);
      expect(cubit.state.totalPengajuan, 0);
      cubit.close();
    });
  });

  group('ThemeCubit', () {
    test('toggle berpindah antara terang dan gelap', () {
      final cubit = ThemeCubit();
      expect(cubit.state, ThemeMode.light);
      cubit.toggle();
      expect(cubit.state, ThemeMode.dark);
      cubit.aturGelap(false);
      expect(cubit.state, ThemeMode.light);
      cubit.close();
    });
  });
}

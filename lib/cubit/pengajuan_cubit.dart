import 'package:flutter_bloc/flutter_bloc.dart';

/// State keranjang pengajuan: daftar nama layanan yang sedang diajukan warga.
class PengajuanState {
  const PengajuanState({this.daftarLayanan = const []});

  final List<String> daftarLayanan;

  /// Nilai turunan: jumlah layanan dalam keranjang pengajuan.
  /// Tidak disimpan terpisah agar selalu sinkron dengan [daftarLayanan].
  int get totalPengajuan => daftarLayanan.length;

  bool memuat(String namaLayanan) => daftarLayanan.contains(namaLayanan);
}

class PengajuanCubit extends Cubit<PengajuanState> {
  PengajuanCubit() : super(const PengajuanState());

  /// Menambahkan layanan ke keranjang. Mengembalikan `false` bila layanan
  /// tersebut sudah ada, agar halaman pemanggil bisa memberi pesan yang sesuai.
  bool tambah(String namaLayanan) {
    if (state.memuat(namaLayanan)) return false;
    emit(PengajuanState(daftarLayanan: [...state.daftarLayanan, namaLayanan]));
    return true;
  }

  void hapus(String namaLayanan) {
    emit(PengajuanState(
      daftarLayanan:
          state.daftarLayanan.where((nama) => nama != namaLayanan).toList(),
    ));
  }

  /// Mengirim seluruh isi keranjang sekaligus ke dinas terkait (simulasi),
  /// lalu mengosongkan keranjang. Mengembalikan jumlah layanan yang terkirim.
  int kirimSemua() {
    final jumlah = state.totalPengajuan;
    emit(const PengajuanState());
    return jumlah;
  }
}

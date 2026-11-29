import 'package:flutter_bloc/flutter_bloc.dart';

/// Menyimpan kumpulan nama layanan yang ditandai favorit oleh warga.
///
/// State berupa [Set] agar satu layanan tidak tercatat dua kali. Setiap
/// perubahan selalu meng-emit salinan baru, bukan mengubah Set lama,
/// sehingga BlocBuilder/BlocSelector mendeteksi perubahan state.
class FavoritCubit extends Cubit<Set<String>> {
  FavoritCubit() : super(const <String>{});

  void tandai(String namaLayanan) {
    if (state.contains(namaLayanan)) return;
    emit({...state, namaLayanan});
  }

  void batalTandai(String namaLayanan) {
    if (!state.contains(namaLayanan)) return;
    emit(Set<String>.from(state)..remove(namaLayanan));
  }

  bool apakahFavorit(String namaLayanan) => state.contains(namaLayanan);
}

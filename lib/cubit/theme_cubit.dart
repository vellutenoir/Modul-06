import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Mengelola mode tampilan aplikasi (terang/gelap).
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light);

  void toggle() {
    emit(state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
  }

  void aturGelap(bool gelap) {
    emit(gelap ? ThemeMode.dark : ThemeMode.light);
  }
}

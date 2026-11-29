import 'package:flutter/material.dart';

/// Tema terpusat Nusantara Cerdas Mobile.
///
/// Seed color dipertahankan dari Modul II (biru 0xFF175CD3) agar identitas
/// warna aplikasi tidak berubah. Mode terang dan gelap dibangun dari seed
/// yang sama dengan brightness berbeda.
class AppTheme {
  static const Color seedColor = Color(0xFF175CD3);

  static ThemeData get lightTheme => _bangun(Brightness.light);
  static ThemeData get darkTheme => _bangun(Brightness.dark);

  static ThemeData _bangun(Brightness brightness) {
    final skema = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: skema,
      appBarTheme: AppBarTheme(
        backgroundColor: skema.surfaceContainer,
        foregroundColor: skema.onSurface,
      ),
      cardTheme: CardThemeData(
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      badgeTheme: BadgeThemeData(
        backgroundColor: skema.error,
        textColor: skema.onError,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: skema.surfaceContainerLow,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusantara_cerdas_nav_707012400012/main.dart';

void main() {
  testWidgets('Layar sempit memakai NavigationBar, layar lebar NavigationRail',
      (tester) async {
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    tester.view.physicalSize = const Size(400, 800);
    await tester.pumpWidget(const NusantaraCerdasApp());
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    tester.view.physicalSize = const Size(1200, 800);
    await tester.pumpAndSettle();
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('Bintang favorit, badge pengajuan, dan mode gelap', (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(400, 900);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const NusantaraCerdasApp());

    // Buka tujuan Layanan, tandai layanan pertama sebagai favorit.
    await tester.tap(find.text('Layanan').last);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.star_rounded), findsNothing);
    await tester.tap(find.byIcon(Icons.star_border_rounded).first);
    await tester.pump();
    expect(find.byIcon(Icons.star_rounded), findsOneWidget);

    // Buka rincian, ajukan permohonan -> indikator loading tampil.
    await tester.tap(find.text('Izin Usaha Mikro'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ajukan Permohonan'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Mengirim permohonan...'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    // Kembali ke kerangka: badge menampilkan 1.
    expect(find.text('1'), findsOneWidget);

    // Tujuan Warga: favorit tampil, sakelar mode gelap berfungsi.
    await tester.tap(find.text('Warga').last);
    await tester.pumpAndSettle();
    expect(find.text('Layanan Favorit'), findsOneWidget);
    expect(find.text('Izin Usaha Mikro'), findsWidgets);

    await tester.tap(find.byType(Switch).first);
    await tester.pumpAndSettle();
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });
}

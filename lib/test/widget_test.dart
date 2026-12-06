import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartkasir_app/main.dart';

void main() {
  // Pengujian 1: Memastikan aplikasi SmartKasir berhasil ditampilkan
  testWidgets('SmartKasir berhasil dibuka', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartKasirApp());

    // Memastikan MaterialApp berhasil ditampilkan
    expect(find.byType(MaterialApp), findsOneWidget);

    // Memastikan halaman Splash Screen tampil
    expect(find.text('SmartKasir'), findsOneWidget);

    // Memastikan deskripsi aplikasi tampil
    expect(
      find.text('Aplikasi Kasir Point of Sale Digital'),
      findsOneWidget,
    );
  });

  // Pengujian 2: Memastikan hitung mundur Splash Screen berjalan
  testWidgets('Timer Splash Screen berjalan', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartKasirApp());

    // Memastikan waktu awal 10 detik
    expect(
      find.text('Menyiapkan sistem SmartKasir (10 detik)...'),
      findsOneWidget,
    );

    // Memajukan waktu selama 1 detik
    await tester.pump(const Duration(seconds: 1));

    // Memastikan waktu berkurang menjadi 9 detik
    expect(
      find.text('Menyiapkan sistem SmartKasir (9 detik)...'),
      findsOneWidget,
    );
  });
}

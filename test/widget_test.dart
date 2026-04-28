import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:latihan3/main.dart';

void main() {
  testWidgets('Cek navigasi dan halaman profil', (WidgetTester tester) async {
    // Build app kita dan memicu frame.
    await tester.pumpWidget(MyApp());

    // Memastikan teks "Profile" muncul di AppBar (sesuai isi profile_page.dart)
    expect(find.text('Profile'), findsWidgets);

    // Memastikan icon person ada di Bottom Navigation Bar
    expect(find.byIcon(Icons.person), findsOneWidget);
    
    // Memastikan icon list ada di Bottom Navigation Bar
    expect(find.byIcon(Icons.list), findsOneWidget);
  });
}
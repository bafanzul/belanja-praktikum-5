import 'package:belanja/main.dart';
import 'package:belanja/main_navigator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ListView membuka detail dengan argumen named route', (
    tester,
  ) async {
    await tester.pumpWidget(const NavigatorApp(useList: true));
    expect(find.byType(ListView), findsOneWidget);
    await tester.tap(find.text('Garam Laut'));
    await tester.pumpAndSettle();
    expect(find.text('Garam Laut'), findsOneWidget);
    expect(find.text('Rp12.000'), findsOneWidget);
    expect(find.text('Stok 18'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(ListView), findsOneWidget);
  });

  testWidgets('Grid memfilter kategori dan menjalankan transisi Hero', (
    tester,
  ) async {
    final router = createRouter();
    addTearDown(router.dispose);
    await tester.pumpWidget(BelanjaApp(router: router));
    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('bayu Fangki zulkarnaen'), findsOneWidget);
    expect(find.text('NIM 23520004'), findsOneWidget);
    await tester.tap(find.text('Buah'));
    await tester.pumpAndSettle();
    expect(find.text('Gula Pasir'), findsNothing);

    final product = find.text('Alpukat Hass');
    await tester.tap(product);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      find.byWidgetPredicate(
        (widget) => widget is Hero && widget.tag == 'alpukat-hass',
        skipOffstage: false,
      ),
      findsNWidgets(2),
    );
    await tester.pumpAndSettle();
    expect(find.text('Detail produk'), findsOneWidget);
    expect(find.text('Rp28.500'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Stroberi Segar'), findsOneWidget);
    expect(find.text('Gula Pasir'), findsNothing);
  });

  testWidgets('Deep link membuka detail tanpa extra', (tester) async {
    final router = createRouter(initialLocation: '/detail/susu-segar');
    addTearDown(router.dispose);
    await tester.pumpWidget(BelanjaApp(router: router));
    await tester.pumpAndSettle();
    expect(find.text('Susu Segar'), findsOneWidget);
    expect(find.text('Stok 16'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Katalog produk'), findsOneWidget);
  });

  testWidgets('ID yang tidak dikenal memberikan jalan kembali', (tester) async {
    final router = createRouter(initialLocation: '/detail/tidak-ada');
    addTearDown(router.dispose);
    await tester.pumpWidget(BelanjaApp(router: router));
    await tester.pumpAndSettle();
    expect(find.text('Produk tidak ditemukan.'), findsOneWidget);
    await tester.tap(find.text('Buka katalog'));
    await tester.pumpAndSettle();
    expect(find.text('Katalog produk'), findsOneWidget);
  });
}

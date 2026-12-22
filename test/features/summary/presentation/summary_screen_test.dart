import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/app/routes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../helpers/fake_summary.dart';
import '../../../helpers/pump_app.dart';

void main() {
  // Рендер PDF и чтение шрифтов — настоящий асинхронный ввод-вывод.
  Future<void> settleIo(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pumpAndSettle();
    }
  }

  testWidgets('preview follows the mockup and the switches', (tester) async {
    await pumpAppAt(tester, AppRoutes.summary);

    expect(find.text('МЕДИЦИНСКАЯ СВОДКА'), findsOneWidget);
    expect(find.text('Анна'), findsOneWidget);
    expect(find.textContaining('Сформирована'), findsOneWidget);
    expect(find.textContaining('Осмотры: '), findsOneWidget);
    expect(find.textContaining('Лекарства: '), findsOneWidget);
    expect(find.textContaining('Магний B6'), findsOneWidget);
    expect(find.textContaining('Ферритин: '), findsOneWidget);

    Switch toggle(String key) => tester.widget<Switch>(
      find.descendant(of: find.byKey(Key(key)), matching: find.byType(Switch)),
    );
    expect(toggle('summary-labs').value, isTrue);
    expect(toggle('summary-meds').value, isTrue);
    expect(toggle('summary-visits').value, isFalse);

    await tester.tap(find.byKey(const Key('summary-meds')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Лекарства: '), findsNothing);

    await tester.tap(find.byKey(const Key('summary-labs')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Ферритин: '), findsNothing);
    expect(find.textContaining('Осмотры: '), findsOneWidget);
  });

  testWidgets('share sends a PDF without the name in the file name', (
    tester,
  ) async {
    final sharer = FakeSummarySharer();
    await pumpAppAt(tester, AppRoutes.summary, summarySharer: sharer);

    await tester.tap(find.byKey(const Key('summary-share')));
    await settleIo(tester);

    expect(sharer.lastFileName, 'svodka-2026-12-17.pdf');
    expect(ascii.decode(sharer.lastPdf!.sublist(0, 5)), '%PDF-');
  });

  testWidgets('QR shows a link to the uploaded PDF; it can be revoked', (
    tester,
  ) async {
    final links = FakeSummaryLinkRepository();
    await pumpAppAt(tester, AppRoutes.summary, summaryLinks: links);

    await tester.tap(find.byKey(const Key('summary-qr')));
    await settleIo(tester);

    expect(links.stored, isNotNull);
    final qr = tester.widget<QrImageView>(
      find.byKey(const Key('summary-qr-image')),
    );
    expect(qr, isNotNull);
    expect(find.text('Покажите QR врачу'), findsOneWidget);
    expect(find.textContaining('до 18.12, 12:00'), findsOneWidget);

    await tester.tap(find.byKey(const Key('summary-qr-revoke')));
    await tester.pumpAndSettle();
    expect(links.revokeCalls, 1);
    expect(find.text('Ссылка отозвана'), findsOneWidget);
    expect(find.byKey(const Key('summary-qr-image')), findsNothing);
  });

  testWidgets('without Supabase the link is unavailable', (tester) async {
    await pumpAppAt(tester, AppRoutes.summary);

    await tester.tap(find.byKey(const Key('summary-qr')));
    await settleIo(tester);

    expect(
      find.text('Ссылка доступна только при подключённом Supabase'),
      findsOneWidget,
    );
    expect(find.byKey(const Key('summary-qr-image')), findsNothing);
  });
}

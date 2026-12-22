import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health_app/features/plan/domain/plan_item.dart';
import 'package:health_app/features/summary/domain/doctor_summary.dart';
import 'package:health_app/features/summary/presentation/summary_pdf.dart';
import 'package:health_app/l10n/app_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:pdf/widgets.dart' as pw;

void main() {
  late SummaryFonts fonts;

  setUpAll(() async {
    await initializeDateFormatting('ro');
    pw.Font load(String name) => pw.Font.ttf(
      File('assets/pdf_fonts/$name').readAsBytesSync().buffer.asByteData(),
    );
    fonts = (
      regular: load('manrope_regular.ttf'),
      bold: load('manrope_extrabold.ttf'),
    );
  });

  test('empty sections still render a valid document', () async {
    final bytes = await renderSummaryPdf(
      DoctorSummary(
        patientName: null,
        generatedAt: DateTime(2026, 12, 17, 12),
        labs: const [],
        meds: const [],
        plan: const PlanOverview(items: []),
        visits: const [],
      ),
      l10n: lookupAppLocalizations(const Locale('ro')),
      locale: 'ro',
      fonts: fonts,
    );
    expect(ascii.decode(bytes.sublist(0, 5)), '%PDF-');
  });

  test('file name has the date and no personal data', () {
    expect(summaryFileName(DateTime(2026, 12, 7, 9)), 'svodka-2026-12-07.pdf');
  });
}

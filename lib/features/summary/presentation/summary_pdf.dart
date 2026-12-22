import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../l10n/app_localizations.dart';
import '../../labs/domain/labs_calculator.dart';
import '../../labs/presentation/widgets/lab_format.dart';
import '../../plan/presentation/widgets/plan_status_style.dart';
import '../domain/doctor_summary.dart';

/// Шрифты PDF: стандартные шрифты PDF не содержат кириллицы.
typedef SummaryFonts = ({pw.Font regular, pw.Font bold});

const _ink = PdfColor.fromInt(0xFF0B1736);
const _muted = PdfColor.fromInt(0xFF46577A);
const _accent = PdfColor.fromInt(0xFF1F5FBF);
const _line = PdfColor.fromInt(0xFFD5DFF0);
const _gold = PdfColor.fromInt(0xFFC9A45C);
const _headerFill = PdfColor.fromInt(0xFFE9EFFB);

/// Сводка для врача в PDF (A4). Только данные пользователя, без выводов.
Future<Uint8List> renderSummaryPdf(
  DoctorSummary summary, {
  required AppLocalizations l10n,
  required String locale,
  required SummaryFonts fonts,
}) {
  final date = DateFormat('dd.MM.yyyy', locale);
  final generated = DateFormat.yMMMMd(locale).format(summary.generatedAt);

  final doc = pw.Document(
    title: l10n.summaryPdfTitle,
    creator: l10n.appTitle,
    theme: pw.ThemeData.withFont(base: fonts.regular, bold: fonts.bold),
  );

  pw.Widget section(String title, List<pw.Widget> body) => pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.SizedBox(height: 18),
      pw.Text(
        title,
        style: pw.TextStyle(
          fontWeight: pw.FontWeight.bold,
          fontSize: 13,
          color: _accent,
        ),
      ),
      pw.SizedBox(height: 6),
      ...body,
    ],
  );

  pw.Widget table(List<String> headers, List<List<String>> rows) => rows.isEmpty
      ? pw.Text(
          l10n.summaryEmptySection,
          style: const pw.TextStyle(color: _muted),
        )
      : pw.TableHelper.fromTextArray(
          headers: headers,
          data: rows,
          border: const pw.TableBorder(
            horizontalInside: pw.BorderSide(color: _line, width: 0.5),
            bottom: pw.BorderSide(color: _line, width: 0.5),
          ),
          headerDecoration: const pw.BoxDecoration(color: _headerFill),
          headerStyle: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            fontSize: 9,
            color: _ink,
          ),
          cellStyle: const pw.TextStyle(fontSize: 9, color: _ink),
          cellAlignment: pw.Alignment.centerLeft,
          headerAlignment: pw.Alignment.centerLeft,
          cellPadding: const pw.EdgeInsets.symmetric(
            horizontal: 5,
            vertical: 4,
          ),
        );

  String flagText(RangeFlag flag) => switch (flag) {
    RangeFlag.normal => l10n.rangeNormal,
    RangeFlag.low => '↓ ${l10n.rangeLow}',
    RangeFlag.high => '↑ ${l10n.rangeHigh}',
  };

  String trendText(Trend? trend) => switch (trend) {
    Trend.up => l10n.summaryTrendUpShort,
    Trend.down => l10n.summaryTrendDownShort,
    Trend.stable => l10n.summaryTrendStable,
    null => '—',
  };

  final plan = summary.plan;

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.fromLTRB(40, 36, 40, 36),
      header: (context) => context.pageNumber == 1
          ? pw.SizedBox()
          : pw.Container(
              alignment: pw.Alignment.centerRight,
              margin: const pw.EdgeInsets.only(bottom: 8),
              child: pw.Text(
                '${l10n.summaryPdfTitle} · ${summary.patientName ?? l10n.summaryNoName}',
                style: const pw.TextStyle(fontSize: 8, color: _muted),
              ),
            ),
      footer: (context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Divider(color: _line, thickness: 0.5),
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Text(
                  l10n.summaryDisclaimer,
                  style: const pw.TextStyle(fontSize: 7.5, color: _muted),
                ),
              ),
              pw.SizedBox(width: 12),
              pw.Text(
                l10n.summaryPage(context.pageNumber, context.pagesCount),
                style: const pw.TextStyle(fontSize: 7.5, color: _muted),
              ),
            ],
          ),
        ],
      ),
      build: (context) => [
        pw.Container(height: 4, color: _gold),
        pw.SizedBox(height: 12),
        pw.Text(
          l10n.summaryHeading,
          style: pw.TextStyle(
            fontSize: 10,
            fontWeight: pw.FontWeight.bold,
            color: _accent,
            letterSpacing: 1,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          summary.patientName ?? l10n.summaryNoName,
          style: pw.TextStyle(
            fontSize: 20,
            fontWeight: pw.FontWeight.bold,
            color: _ink,
          ),
        ),
        pw.SizedBox(height: 2),
        pw.Text(
          l10n.summaryGenerated(generated),
          style: const pw.TextStyle(fontSize: 10, color: _muted),
        ),
        if (summary.labs.isNotEmpty)
          section(l10n.summaryLabsSection, [
            table(
              [
                l10n.summaryColIndicator,
                l10n.summaryColValue,
                l10n.summaryColRef,
                l10n.summaryColDate,
                l10n.summaryColStatus,
                l10n.summaryColTrend,
              ],
              [
                for (final r in summary.labs)
                  [
                    r.indicator.name,
                    '${formatLabValue(r.latest.value, locale)} ${r.indicator.unit}',
                    refRangeText(l10n, r.indicator, locale) ?? '—',
                    date.format(r.latest.takenAt),
                    flagText(r.flag),
                    trendText(r.trend),
                  ],
              ],
            ),
          ]),
        if (summary.meds.isNotEmpty)
          section(l10n.summaryMedsSection, [
            table(
              [
                l10n.summaryColMed,
                l10n.summaryColDosage,
                l10n.summaryColTimes,
                l10n.summaryColCourse,
              ],
              [
                for (final m in summary.meds)
                  [
                    [
                      m.medication.name,
                      if (m.medication.instruction case final i?
                          when i.isNotEmpty)
                        i,
                    ].join(', '),
                    m.medication.dosage,
                    m.medication.times.map((t) => t.label).join(', '),
                    switch (m.progress) {
                      final p? => l10n.summaryCourseDay(
                        (p.elapsedDays + 1).clamp(
                          1,
                          p.elapsedDays + p.remainingDays,
                        ),
                        p.elapsedDays + p.remainingDays,
                      ),
                      null => l10n.summaryPermanent,
                    },
                  ],
              ],
            ),
          ]),
        section(l10n.summaryPlanSection, [
          pw.Text(
            l10n.summaryChecks(plan.okCount, plan.total),
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10),
          ),
          pw.SizedBox(height: 6),
          table(
            [
              l10n.summaryColCheckup,
              l10n.summaryColStatus,
              l10n.summaryColLastVisit,
              l10n.summaryColNextDue,
            ],
            [
              for (final i in plan.items)
                [
                  i.rule.title,
                  i.status.label(l10n),
                  if (i.lastDoneAt case final d?) date.format(d) else '—',
                  if (i.nextDue case final d?) date.format(d) else '—',
                ],
            ],
          ),
        ]),
        if (summary.visits.isNotEmpty)
          section(l10n.summaryVisitsSection, [
            for (final v in summary.visits)
              pw.Container(
                padding: const pw.EdgeInsets.symmetric(vertical: 5),
                decoration: const pw.BoxDecoration(
                  border: pw.Border(
                    bottom: pw.BorderSide(color: _line, width: 0.5),
                  ),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      [
                        date.format(v.date),
                        v.specialty,
                        ?v.doctor,
                        ?v.clinic,
                      ].join(' · '),
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 9.5,
                      ),
                    ),
                    if (v.conclusion case final c? when c.isNotEmpty)
                      pw.Padding(
                        padding: const pw.EdgeInsets.only(top: 2),
                        child: pw.Text(
                          c,
                          style: const pw.TextStyle(fontSize: 9),
                        ),
                      ),
                  ],
                ),
              ),
          ]),
      ],
    ),
  );
  return doc.save();
}

/// Имя файла без персональных данных: «svodka-2026-12-17.pdf».
String summaryFileName(DateTime now) =>
    'svodka-${DateFormat('yyyy-MM-dd').format(now)}.pdf';

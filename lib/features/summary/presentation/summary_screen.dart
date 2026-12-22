import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../app/routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../core/errors/failure.dart';
import '../../../core/errors/failure_message.dart';
import '../../../core/providers/clock_provider.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/glass_top_bar.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../labs/domain/labs_calculator.dart';
import '../../labs/presentation/widgets/lab_format.dart';
import '../domain/doctor_summary.dart';
import '../domain/summary_link.dart';
import 'summary_pdf.dart';
import 'summary_providers.dart';

/// 12 · Сводка для врача: превью, выбор разделов, PDF и ссылка через QR.
class SummaryScreen extends ConsumerStatefulWidget {
  const SummaryScreen({super.key});

  @override
  ConsumerState<SummaryScreen> createState() => _SummaryScreenState();
}

enum _Busy { none, share, qr }

class _SummaryScreenState extends ConsumerState<SummaryScreen> {
  _Busy _busy = _Busy.none;

  Future<Uint8List> _render() async {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (summary, fonts) = await (
      ref.read(doctorSummaryProvider.future),
      ref.read(summaryFontsProvider.future),
    ).wait;
    return renderSummaryPdf(summary, l10n: l10n, locale: locale, fonts: fonts);
  }

  Future<void> _run(_Busy kind, Future<void> Function() task) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = kind);
    try {
      await task();
    } on UnsupportedError {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.summaryQrUnavailable)),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            e is Failure ? failureMessage(l10n, e) : l10n.summaryError,
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = _Busy.none);
    }
  }

  Future<void> _share() => _run(_Busy.share, () async {
    final pdf = await _render();
    final now = ref.read(clockProvider)();
    await ref
        .read(summarySharerProvider)
        .sharePdf(pdf, fileName: summaryFileName(now));
  });

  Future<void> _showQr() async {
    SummaryLink? link;
    await _run(_Busy.qr, () async {
      final pdf = await _render();
      link = await ref
          .read(summaryLinkRepositoryProvider)
          .create(pdf, now: ref.read(clockProvider)());
    });
    final ready = link;
    if (ready == null || !mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => _QrSheet(link: ready),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final summary = ref.watch(doctorSummaryProvider);
    final options = ref.watch(summaryOptionsControllerProvider);
    final notifier = ref.read(summaryOptionsControllerProvider.notifier);
    final busy = _busy != _Busy.none;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlassTopBar(
              title: l10n.screenSummary,
              fallbackLocation: AppRoutes.profile,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                children: [
                  switch (summary) {
                    AsyncData(:final value) => _PreviewCard(summary: value),
                    AsyncError(:final error) => ErrorView(
                      error: error,
                      onRetry: () => ref.invalidate(doctorSummaryProvider),
                    ),
                    _ => const SizedBox(
                      height: 180,
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  },
                  const SizedBox(height: 14),
                  GlassCard(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        _ToggleRow(
                          key: const Key('summary-labs'),
                          title: l10n.summaryIncludeLabs,
                          value: options.labs,
                          onChanged: busy
                              ? null
                              : (v) => notifier.set(options.copyWith(labs: v)),
                        ),
                        const Divider(height: 1),
                        _ToggleRow(
                          key: const Key('summary-meds'),
                          title: l10n.summaryIncludeMeds,
                          value: options.meds,
                          onChanged: busy
                              ? null
                              : (v) => notifier.set(options.copyWith(meds: v)),
                        ),
                        const Divider(height: 1),
                        _ToggleRow(
                          key: const Key('summary-visits'),
                          title: l10n.summaryIncludeVisits,
                          value: options.visits,
                          onChanged: busy
                              ? null
                              : (v) =>
                                    notifier.set(options.copyWith(visits: v)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Row(
                spacing: 10,
                children: [
                  Expanded(
                    flex: 6,
                    child: GradientButton(
                      key: const Key('summary-share'),
                      label: l10n.summarySharePdf,
                      loading: _busy == _Busy.share,
                      onPressed: summary.hasValue && !busy ? _share : null,
                    ),
                  ),
                  Expanded(
                    flex: 5,
                    child: OutlinedButton(
                      key: const Key('summary-qr'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(56),
                        foregroundColor: AppColors.link,
                        backgroundColor: Colors.white.withValues(alpha: 0.7),
                        side: const BorderSide(color: Colors.white),
                        textStyle: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      onPressed: summary.hasValue && !busy ? _showQr : null,
                      child: _busy == _Busy.qr
                          ? const SizedBox.square(
                              dimension: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                              ),
                            )
                          : Text(l10n.summaryShowQr),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Белая карточка-превью с золотой полосой, как первая страница PDF.
class _PreviewCard extends StatelessWidget {
  const _PreviewCard({required this.summary});

  final DoctorSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final generated = DateFormat.yMMMMd(locale).format(summary.generatedAt);

    String labLine(SummaryLabRow r) {
      final base = l10n.summaryLabLine(
        r.indicator.name,
        formatLabValue(r.latest.value, locale),
        r.indicator.unit,
      );
      final suffix = switch (r.trend) {
        Trend.up => ' (${l10n.summaryTrendUp})',
        Trend.down => ' (${l10n.summaryTrendDown})',
        _ => '',
      };
      final flag = r.flag == RangeFlag.normal ? '' : ' · ${r.flag.label(l10n)}';
      return '$base$suffix$flag';
    }

    final lines = [
      for (final r in summary.labs.take(3)) labLine(r),
      if (summary.meds.isNotEmpty)
        l10n.summaryMedsLine(
          summary.meds.map((m) => m.medication.name).join(', '),
        ),
      l10n.summaryChecks(summary.plan.okCount, summary.plan.total),
    ];

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.2),
            blurRadius: 46,
            offset: const Offset(0, 22),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 6,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.goldLight, AppColors.gold],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 14,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 6,
                    children: [
                      Text(
                        l10n.summaryHeading,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: AppColors.link,
                          letterSpacing: 1,
                        ),
                      ),
                      Text(
                        summary.patientName ?? l10n.summaryNoName,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        l10n.summaryGenerated(generated),
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const Divider(height: 9, color: AppColors.linkSoft),
                      for (final line in lines)
                        Text(
                          line,
                          style: const TextStyle(fontSize: 13, height: 1.45),
                        ),
                    ],
                  ),
                ),
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.chartGrid, width: 1.5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.picture_as_pdf_outlined,
                    size: 32,
                    color: AppColors.link,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final onChanged = this.onChanged;
    return MergeSemantics(
      child: InkWell(
        onTap: onChanged == null ? null : () => onChanged(!value),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Switch(value: value, onChanged: onChanged),
            ],
          ),
        ),
      ),
    );
  }
}

/// QR со ссылкой на PDF, срок действия и отзыв ссылки.
class _QrSheet extends ConsumerStatefulWidget {
  const _QrSheet({required this.link});

  final SummaryLink link;

  @override
  ConsumerState<_QrSheet> createState() => _QrSheetState();
}

class _QrSheetState extends ConsumerState<_QrSheet> {
  bool _revoking = false;

  Future<void> _revoke() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    setState(() => _revoking = true);
    try {
      await ref.read(summaryLinkRepositoryProvider).revoke();
      navigator.pop();
      messenger.showSnackBar(SnackBar(content: Text(l10n.summaryQrRevoked)));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(failureMessage(l10n, e))));
      if (mounted) setState(() => _revoking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final until = DateFormat(
      'dd.MM, HH:mm',
      locale,
    ).format(widget.link.expiresAt.toLocal());

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Text(
              l10n.summaryQrTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.chartGrid, width: 1.5),
                borderRadius: BorderRadius.circular(18),
              ),
              child: QrImageView(
                key: const Key('summary-qr-image'),
                data: widget.link.url.toString(),
                size: 220,
                backgroundColor: Colors.white,
                eyeStyle: const QrEyeStyle(
                  eyeShape: QrEyeShape.square,
                  color: AppColors.textPrimary,
                ),
                dataModuleStyle: const QrDataModuleStyle(
                  dataModuleShape: QrDataModuleShape.square,
                  color: AppColors.textPrimary,
                ),
                semanticsLabel: l10n.summaryQrTitle,
              ),
            ),
            Text(
              l10n.summaryQrBody(until),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            TextButton.icon(
              key: const Key('summary-qr-revoke'),
              onPressed: _revoking ? null : _revoke,
              icon: const Icon(Icons.link_off_rounded),
              label: Text(l10n.summaryQrRevoke),
            ),
          ],
        ),
      ),
    );
  }
}

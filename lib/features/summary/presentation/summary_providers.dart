import 'package:flutter/services.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/config/env.dart';
import '../../../core/providers/clock_provider.dart';
import '../../../core/supabase/supabase_providers.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../labs/presentation/labs_providers.dart';
import '../../meds/presentation/meds_providers.dart';
import '../../plan/presentation/plan_providers.dart';
import '../../profile/presentation/profile_providers.dart';
import '../../visits/presentation/visits_providers.dart';
import '../data/demo_summary_link_repository.dart';
import '../data/share_plus_summary_sharer.dart';
import '../data/supabase_summary_link_repository.dart';
import '../domain/doctor_summary.dart';
import '../domain/summary_calculator.dart';
import '../domain/summary_link.dart';
import 'summary_pdf.dart';

part 'summary_providers.g.dart';

/// Разделы сводки (переключатели на экране 12); по умолчанию как в макете.
@riverpod
class SummaryOptionsController extends _$SummaryOptionsController {
  @override
  SummaryOptions build() => const SummaryOptions();

  void set(SummaryOptions options) => state = options;
}

@riverpod
Future<DoctorSummary> doctorSummary(Ref ref) async {
  final options = ref.watch(summaryOptionsControllerProvider);
  final (profile, labs, meds, plan, visits) = await (
    ref.watch(profileControllerProvider.future),
    ref.watch(labsControllerProvider.future),
    ref.watch(medsControllerProvider.future),
    ref.watch(planOverviewProvider.future),
    ref.watch(visitsControllerProvider.future),
  ).wait;
  return buildSummary(
    patientName: profile?.fullName,
    options: options,
    indicators: labs.indicators,
    measurements: labs.measurements,
    meds: meds.meds,
    plan: plan,
    visits: visits,
    now: ref.watch(clockProvider)(),
  );
}

/// Manrope из assets: работает офлайн и содержит кириллицу.
@Riverpod(keepAlive: true)
Future<SummaryFonts> summaryFonts(Ref ref) async {
  final (regular, bold) = await (
    rootBundle.load('assets/pdf_fonts/manrope_regular.ttf'),
    rootBundle.load('assets/pdf_fonts/manrope_extrabold.ttf'),
  ).wait;
  return (regular: pw.Font.ttf(regular), bold: pw.Font.ttf(bold));
}

@Riverpod(keepAlive: true)
SummaryLinkRepository summaryLinkRepository(Ref ref) {
  ref.watch(currentUserIdProvider);
  return Env.hasSupabase
      ? SupabaseSummaryLinkRepository(ref.watch(supabaseClientProvider))
      : const DemoSummaryLinkRepository();
}

@Riverpod(keepAlive: true)
SummarySharer summarySharer(Ref ref) => const SharePlusSummarySharer();

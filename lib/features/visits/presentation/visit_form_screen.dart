import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../core/providers/clock_provider.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../l10n/app_localizations.dart';
import '../../plan/domain/checkup_rule.dart';
import '../../plan/presentation/plan_providers.dart';
import '../domain/visit.dart';
import '../domain/visit_attachment.dart';
import 'attachment_picker.dart';
import 'attachment_viewer_screen.dart';
import 'visits_providers.dart';
import 'widgets/visit_attachments_section.dart';

/// 10 · Новый визит / редактирование визита.
///
/// Без [visitId] — создание, с ним — редактирование и удаление.
class VisitFormScreen extends ConsumerWidget {
  const VisitFormScreen({super.key, this.visitId});

  final String? visitId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final id = visitId;
    final rules = ref.watch(planRulesProvider);
    final visit = id == null
        ? const AsyncData<Visit?>(null)
        : ref.watch(visitByIdProvider(id));

    Widget body() {
      if (rules.hasError || visit.hasError) {
        return ErrorView(
          error: rules.error ?? visit.error,
          onRetry: () {
            ref.invalidate(planRulesProvider);
            if (id != null) ref.invalidate(visitByIdProvider(id));
          },
        );
      }
      if (!rules.hasValue || !visit.hasValue) {
        return const Center(child: CircularProgressIndicator());
      }
      if (id != null && visit.value == null) {
        return Center(child: Text(l10n.visitNotFound));
      }
      return _VisitForm(rules: rules.value!, initial: visit.value);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(id == null ? l10n.screenNewVisit : l10n.visitEdit),
        actions: [
          if (id != null && visit.value != null)
            IconButton(
              key: const Key('visit-delete'),
              tooltip: l10n.visitDelete,
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: () => _confirmDelete(context, ref, id),
            ),
        ],
      ),
      body: body(),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    String id,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.visitDelete),
        content: Text(l10n.visitDeleteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.visitDeleteAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    final notifier = ref.read(visitsControllerProvider.notifier);
    // Сначала закрываем форму, чтобы она не мигнула «Визит не найден».
    context.pop();
    try {
      await notifier.delete(id);
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.commonSaveError)));
    }
  }
}

/// Значение выпадающего списка для визита вне плана.
const _otherSpecialist = '_other';

class _VisitForm extends ConsumerStatefulWidget {
  const _VisitForm({required this.rules, this.initial});

  final List<CheckupRule> rules;
  final Visit? initial;

  @override
  ConsumerState<_VisitForm> createState() => _VisitFormState();
}

class _VisitFormState extends ConsumerState<_VisitForm> {
  final _formKey = GlobalKey<FormState>();
  late final Visit? _initial = widget.initial;
  late final _specialtyName = TextEditingController(
    text: _initial?.ruleId == null ? _initial?.specialty : null,
  );
  late final _doctor = TextEditingController(text: _initial?.doctor);
  late final _clinic = TextEditingController(text: _initial?.clinic);
  late final _conclusion = TextEditingController(text: _initial?.conclusion);
  late final DateTime _today = dateOnly(ref.read(clockProvider)());
  late DateTime _date = _initial?.date ?? _today;
  late String? _selection = switch (_initial) {
    null => null,
    Visit(:final ruleId?) => ruleId,
    _ => _otherSpecialist,
  };
  late bool _remindNext = _initial?.remindNext ?? true;
  bool _saving = false;

  /// Сохранённые файлы, которые остаются; убранные — удалятся при сохранении.
  late final List<VisitAttachment> _stored = [...?_initial?.attachments];
  final List<VisitAttachment> _removed = [];

  /// Новые файлы; загрузятся при сохранении.
  final List<AttachmentUpload> _pending = [];

  CheckupRule? get _rule {
    for (final r in widget.rules) {
      if (r.id == _selection) return r;
    }
    return null;
  }

  @override
  void dispose() {
    _specialtyName.dispose();
    _doctor.dispose();
    _clinic.dispose();
    _conclusion.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(1950),
      // Визит в будущем сломал бы расчёт плана.
      lastDate: _today,
    );
    if (picked != null) setState(() => _date = dateOnly(picked));
  }

  Future<void> _addAttachment() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final picker = ref.read(attachmentPickerProvider);

    final source = await showModalBottomSheet<AttachmentSource>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (source, icon, label) in [
              (
                AttachmentSource.camera,
                Icons.photo_camera_outlined,
                l10n.attachCamera,
              ),
              (
                AttachmentSource.gallery,
                Icons.photo_library_outlined,
                l10n.attachGallery,
              ),
              (
                AttachmentSource.pdf,
                Icons.picture_as_pdf_outlined,
                l10n.attachPdf,
              ),
            ])
              ListTile(
                leading: Icon(icon),
                title: Text(label),
                onTap: () => Navigator.pop(context, source),
              ),
          ],
        ),
      ),
    );
    if (source == null) return;

    final AttachmentUpload? file;
    try {
      file = await picker.pick(source);
    } catch (_) {
      // Нет доступа к камере/галерее или сбой плагина.
      messenger.showSnackBar(SnackBar(content: Text(l10n.attachPickError)));
      return;
    }
    if (file == null || !mounted) return;

    final problem = validateAttachment(
      file,
      currentCount: _stored.length + _pending.length,
    );
    if (problem != null) {
      final message = switch (problem) {
        AttachmentProblem.unsupported => l10n.attachUnsupported,
        AttachmentProblem.tooLarge => l10n.attachTooLarge(
          maxAttachmentBytes ~/ (1024 * 1024),
        ),
        AttachmentProblem.tooMany => l10n.attachTooMany(maxAttachmentsPerVisit),
      };
      messenger.showSnackBar(SnackBar(content: Text(message)));
      return;
    }
    setState(() => _pending.add(file!));
  }

  String? _text(TextEditingController c) {
    final v = c.text.trim();
    return v.isEmpty ? null : v;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final rule = _rule;
    final specialty = rule?.title ?? _specialtyName.text.trim();
    final notifier = ref.read(visitsControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);

    setState(() => _saving = true);
    try {
      final initial = _initial;
      if (initial == null) {
        await notifier.add(
          VisitDraft(
            date: _date,
            ruleId: rule?.id,
            specialty: specialty,
            doctor: _text(_doctor),
            clinic: _text(_clinic),
            conclusion: _text(_conclusion),
            remindNext: _remindNext,
          ),
          files: [..._pending],
        );
      } else {
        await notifier.save(
          initial.copyWith(
            date: _date,
            ruleId: rule?.id,
            specialty: specialty,
            doctor: _text(_doctor),
            clinic: _text(_clinic),
            conclusion: _text(_conclusion),
            remindNext: _remindNext,
          ),
          added: [..._pending],
          removed: [..._removed],
        );
      }
      if (mounted) context.pop();
    } on AttachmentsNotSavedException {
      // Визит сохранён; журнал уже показывает, какие файлы прикрепились.
      messenger.showSnackBar(SnackBar(content: Text(l10n.attachNotSaved)));
      if (mounted) context.pop();
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.commonSaveError)));
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateText = DateFormat('dd.MM.yyyy', locale);
    final rule = _rule;

    String? required(String? v) =>
        (v == null || v.trim().isEmpty) ? l10n.validationRequired : null;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              children: [
                DropdownButtonFormField<String>(
                  key: const Key('visit-specialty'),
                  initialValue: _selection,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.visitFieldSpecialty,
                    prefixIcon: const Icon(Icons.medical_services_outlined),
                  ),
                  items: [
                    for (final r in widget.rules)
                      DropdownMenuItem(value: r.id, child: Text(r.title)),
                    DropdownMenuItem(
                      value: _otherSpecialist,
                      child: Text(l10n.visitOtherSpecialist),
                    ),
                  ],
                  onChanged: (v) => setState(() => _selection = v),
                  validator: (v) => v == null ? l10n.validationRequired : null,
                ),
                if (_selection == _otherSpecialist) ...[
                  const SizedBox(height: 12),
                  TextFormField(
                    key: const Key('visit-specialty-name'),
                    controller: _specialtyName,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: l10n.visitFieldSpecialtyName,
                    ),
                    validator: required,
                  ),
                ],
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('visit-doctor'),
                  controller: _doctor,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: l10n.visitFieldDoctor,
                    hintText: l10n.visitFieldDoctorHint,
                    prefixIcon: const Icon(Icons.person_outline_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                InkWell(
                  key: const Key('visit-date'),
                  onTap: _pickDate,
                  borderRadius: BorderRadius.circular(16),
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: l10n.visitFieldDate,
                      prefixIcon: const Icon(Icons.calendar_today_outlined),
                    ),
                    child: Text(dateText.format(_date)),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('visit-clinic'),
                  controller: _clinic,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: l10n.visitFieldClinic,
                    prefixIcon: const Icon(Icons.place_outlined),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('visit-conclusion'),
                  controller: _conclusion,
                  textCapitalization: TextCapitalization.sentences,
                  minLines: 3,
                  maxLines: 6,
                  decoration: InputDecoration(
                    labelText: l10n.visitFieldConclusion,
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 14),
                VisitAttachmentsSection(
                  stored: _stored,
                  pending: _pending,
                  onAdd: _saving ? null : _addAttachment,
                  onOpenStored: (a) => AttachmentViewerScreen.open(
                    context,
                    AttachmentViewerScreen.stored(attachment: a),
                  ),
                  onOpenPending: (f) => AttachmentViewerScreen.open(
                    context,
                    AttachmentViewerScreen.local(
                      fileName: f.fileName,
                      bytes: f.bytes,
                    ),
                  ),
                  onRemoveStored: _saving
                      ? null
                      : (a) => setState(() {
                          _stored.remove(a);
                          _removed.add(a);
                        }),
                  onRemovePending: _saving
                      ? null
                      : (f) => setState(() => _pending.remove(f)),
                ),
                if (rule != null) ...[
                  const SizedBox(height: 14),
                  GlassCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Column(
                      children: [
                        Row(
                          spacing: 12,
                          children: [
                            Icon(
                              Icons.event_repeat_rounded,
                              color: tokens.textSecondary,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 2,
                                children: [
                                  Text(
                                    l10n.visitNextCheckup,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    l10n.visitNextCheckupIn(
                                      rule.intervalMonths,
                                      dateText.format(
                                        addMonths(_date, rule.intervalMonths),
                                      ),
                                    ),
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: tokens.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 20),
                        MergeSemantics(
                          child: Row(
                            spacing: 12,
                            children: [
                              Icon(
                                Icons.notifications_active_outlined,
                                color: tokens.textSecondary,
                              ),
                              Expanded(
                                child: Text(
                                  l10n.visitRemindNext,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Switch(
                                key: const Key('visit-remind-next'),
                                value: _remindNext,
                                onChanged: _saving
                                    ? null
                                    : (v) => setState(() => _remindNext = v),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          SafeArea(
            top: false,
            minimum: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: FilledButton(
              key: const Key('visit-save'),
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox.square(
                      dimension: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                  : Text(l10n.visitSave),
            ),
          ),
        ],
      ),
    );
  }
}

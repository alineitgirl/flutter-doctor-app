import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../core/providers/clock_provider.dart';
import '../../../core/utils/date_utils.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/dose_time.dart';
import '../domain/medication.dart';
import 'meds_providers.dart';

/// Форма нового лекарства (макета нет — стиль по теме приложения).
class AddMedicationScreen extends ConsumerStatefulWidget {
  const AddMedicationScreen({super.key});

  @override
  ConsumerState<AddMedicationScreen> createState() =>
      _AddMedicationScreenState();
}

class _AddMedicationScreenState extends ConsumerState<AddMedicationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _dosage = TextEditingController();
  final _instruction = TextEditingController();
  final _duration = TextEditingController();
  final List<DoseTime> _times = [const DoseTime(9, 0)];
  late DateTime _startDate = dateOnly(ref.read(clockProvider)());
  bool _timesError = false;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _dosage.dispose();
    _instruction.dispose();
    _duration.dispose();
    super.dispose();
  }

  Future<void> _addTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    if (picked == null) return;
    final time = DoseTime(picked.hour, picked.minute);
    setState(() {
      if (!_times.contains(time)) {
        _times
          ..add(time)
          ..sort();
      }
      _timesError = false;
    });
  }

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: _startDate.subtract(const Duration(days: 365)),
      lastDate: _startDate.add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _startDate = dateOnly(picked));
  }

  Future<void> _save() async {
    final formValid = _formKey.currentState!.validate();
    setState(() => _timesError = _times.isEmpty);
    if (!formValid || _times.isEmpty) return;

    final instruction = _instruction.text.trim();
    final duration = _duration.text.trim();
    final draft = MedicationDraft(
      name: _name.text.trim(),
      dosage: _dosage.text.trim(),
      instruction: instruction.isEmpty ? null : instruction,
      times: List.of(_times),
      startDate: _startDate,
      durationDays: duration.isEmpty ? null : int.parse(duration),
    );

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    final errorText = AppLocalizations.of(context).commonSaveError;
    try {
      await ref.read(medsControllerProvider.notifier).add(draft);
      if (mounted) context.pop();
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(errorText)));
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final locale = Localizations.localeOf(context).toLanguageTag();

    String? required(String? v) =>
        (v == null || v.trim().isEmpty) ? l10n.validationRequired : null;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.medsAdd)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            20,
            8,
            20,
            24 + MediaQuery.paddingOf(context).bottom,
          ),
          children: [
            TextFormField(
              key: const Key('med-name'),
              controller: _name,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(labelText: l10n.medsFieldName),
              validator: required,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const Key('med-dosage'),
              controller: _dosage,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: l10n.medsFieldDosage,
                hintText: l10n.medsFieldDosageHint,
              ),
              validator: required,
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const Key('med-instruction'),
              controller: _instruction,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: l10n.medsFieldInstruction,
                hintText: l10n.medsFieldInstructionHint,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.medsFieldTimes,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (final time in _times)
                  InputChip(
                    label: Text(time.label),
                    deleteButtonTooltipMessage: l10n.medsRemoveTime(time.label),
                    onDeleted: () => setState(() => _times.remove(time)),
                  ),
                TextButton.icon(
                  onPressed: _addTime,
                  icon: const Icon(Icons.add_rounded),
                  label: Text(l10n.medsAddTime),
                ),
              ],
            ),
            if (_timesError)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  l10n.medsTimesRequired,
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
            const SizedBox(height: 20),
            InkWell(
              onTap: _pickStartDate,
              borderRadius: BorderRadius.circular(16),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: l10n.medsFieldStart,
                  suffixIcon: const Icon(Icons.calendar_today_outlined),
                ),
                child: Text(DateFormat.yMMMMd(locale).format(_startDate)),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const Key('med-duration'),
              controller: _duration,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: l10n.medsFieldDuration,
                helperText: l10n.medsDurationHint,
                helperStyle: TextStyle(color: tokens.textSecondary),
              ),
              validator: (v) {
                final text = v?.trim() ?? '';
                if (text.isEmpty) return null;
                final n = int.tryParse(text);
                return (n == null || n <= 0 || n > 3650)
                    ? l10n.validationPositiveNumber
                    : null;
              },
            ),
            const SizedBox(height: 28),
            FilledButton(
              key: const Key('med-save'),
              onPressed: _saving ? null : _save,
              child: Text(l10n.commonSave),
            ),
          ],
        ),
      ),
    );
  }
}

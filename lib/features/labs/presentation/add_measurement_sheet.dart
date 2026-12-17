import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers/clock_provider.dart';
import '../../../core/utils/date_utils.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/lab_indicator.dart';
import 'labs_providers.dart';

/// Ручной ввод значения показателя (кнопка «+» на экране динамики).
Future<void> showAddMeasurementSheet(
  BuildContext context,
  LabIndicator indicator,
) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  // Поверх плавающей навигации, иначе она закрывает кнопку «Сохранить».
  useRootNavigator: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => _AddMeasurementSheet(indicator: indicator),
);

/// «5,1» и «5.1» → 5.1; `null`, если это не число больше нуля.
double? parseLabValue(String text) {
  final value = double.tryParse(text.trim().replaceAll(',', '.'));
  return (value == null || value <= 0 || !value.isFinite) ? null : value;
}

class _AddMeasurementSheet extends ConsumerStatefulWidget {
  const _AddMeasurementSheet({required this.indicator});

  final LabIndicator indicator;

  @override
  ConsumerState<_AddMeasurementSheet> createState() =>
      _AddMeasurementSheetState();
}

class _AddMeasurementSheetState extends ConsumerState<_AddMeasurementSheet> {
  final _formKey = GlobalKey<FormState>();
  final _value = TextEditingController();
  late final DateTime _today = dateOnly(ref.read(clockProvider)());
  late DateTime _date = _today;
  bool _saving = false;

  @override
  void dispose() {
    _value.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(1950),
      lastDate: _today,
    );
    if (picked != null) setState(() => _date = dateOnly(picked));
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    final errorText = AppLocalizations.of(context).commonSaveError;
    final navigator = Navigator.of(context);

    setState(() => _saving = true);
    try {
      await ref
          .read(labsControllerProvider.notifier)
          .addMeasurement(
            indicatorId: widget.indicator.id,
            value: parseLabValue(_value.text)!,
            takenAt: _date,
          );
      navigator.pop();
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(errorText)));
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            Text(
              '${l10n.indicatorAddValue}: ${widget.indicator.name}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            TextFormField(
              key: const Key('measurement-value'),
              controller: _value,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
              ],
              decoration: InputDecoration(
                labelText: l10n.indicatorFieldValue(widget.indicator.unit),
              ),
              validator: (v) =>
                  parseLabValue(v ?? '') == null ? l10n.validationNumber : null,
            ),
            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(16),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: l10n.indicatorFieldDate,
                  suffixIcon: const Icon(Icons.calendar_today_outlined),
                ),
                child: Text(DateFormat.yMMMMd(locale).format(_date)),
              ),
            ),
            const SizedBox(height: 4),
            FilledButton(
              key: const Key('measurement-save'),
              onPressed: _saving ? null : _save,
              child: Text(l10n.commonSave),
            ),
          ],
        ),
      ),
    );
  }
}

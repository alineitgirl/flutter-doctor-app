import '../domain/checkup_rule.dart';

const checkupRuleColumns = 'id, title, icon_key, interval_months';

CheckupRule checkupRuleFromRow(Map<String, dynamic> row) => CheckupRule(
  id: row['id'] as String,
  title: row['title'] as String,
  iconKey: row['icon_key'] as String,
  intervalMonths: row['interval_months'] as int,
);

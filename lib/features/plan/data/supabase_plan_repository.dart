import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_guard.dart';
import '../domain/checkup_rule.dart';
import '../domain/plan_repository.dart';
import 'plan_mapper.dart';

class SupabasePlanRepository implements PlanRepository {
  SupabasePlanRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<List<CheckupRule>> rules() => guardSupabase(() async {
    final rows = await _client
        .from('checkup_rules')
        .select(checkupRuleColumns)
        .order('sort_order');
    return rows.map(checkupRuleFromRow).toList();
  });
}

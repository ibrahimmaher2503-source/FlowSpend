# Quickstart: Remote Datasources

**Branch**: `004-remote-datasources` | **Date**: 2026-02-23

## Prerequisites

- Flutter SDK ^3.5.0 installed
- Dependencies: supabase_flutter ^2.12.0 (already in pubspec.yaml)
- `lib/data/supabase_client.dart` exists (feature 003)
- All Freezed models generated in `lib/data/models/`
- Supabase database schema deployed (tables, views, RLS, triggers)

## Implementation Order

### Step 1: Create directory structure

```
lib/data/datasources/remote/
```

### Step 2: Implement datasources (recommended order)

Build in dependency order — simpler entities first, then entities with
specialized methods:

1. **profile_remote_ds.dart** — simplest (3 methods, single-row entity)
2. **category_remote_ds.dart** — standard CRUD (5 methods)
3. **wallet_remote_ds.dart** — standard CRUD (5 methods)
4. **recurring_remote_ds.dart** — standard CRUD (5 methods)
5. **subscription_remote_ds.dart** — CRUD + getUpcoming (6 methods)
6. **installment_remote_ds.dart** — CRUD + getActive (6 methods)
7. **asset_remote_ds.dart** — CRUD + updateMarketValue (6 methods)
8. **savings_goal_remote_ds.dart** — CRUD + contribute (6 methods)
9. **shopping_list_remote_ds.dart** — CRUD + markPurchased (6 methods)
10. **impulse_buy_remote_ds.dart** — CRUD + decide (6 methods)
11. **transaction_remote_ds.dart** — most complex (7 methods + filters + joins + views)

### Step 3: Standard CRUD pattern (template)

Every datasource follows this pattern (example: wallet):

```dart
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../models/wallet_model.dart';

class WalletRemoteDs {
  final SupabaseClient _client;

  WalletRemoteDs(this._client);

  Future<List<WalletModel>> getAll(String userId) async {
    final data = await _client
        .from('wallets')
        .select()
        .eq('user_id', userId)
        .order('sort_order');
    return data.map((e) => WalletModel.fromJson(e)).toList();
  }

  Future<WalletModel> getById(String id) async {
    final data = await _client
        .from('wallets')
        .select()
        .eq('id', id)
        .single();
    return WalletModel.fromJson(data);
  }

  Future<WalletModel> insert(WalletModel model) async {
    final data = await _client
        .from('wallets')
        .insert(model.toJson()..remove('id'))
        .select()
        .single();
    return WalletModel.fromJson(data);
  }

  Future<WalletModel> update(WalletModel model) async {
    final data = await _client
        .from('wallets')
        .update(model.toJson())
        .eq('id', model.id)
        .select()
        .single();
    return WalletModel.fromJson(data);
  }

  Future<void> delete(String id) async {
    await _client
        .from('wallets')
        .delete()
        .eq('id', id);
  }
}
```

### Step 4: Transaction datasource (complex example)

```dart
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../models/transaction_model.dart';

class TransactionRemoteDs {
  final SupabaseClient _client;

  TransactionRemoteDs(this._client);

  Future<List<TransactionModel>> getAll(
    String userId, {
    DateTime? dateFrom,
    DateTime? dateTo,
    String? categoryId,
    String? type,
    String? projectTag,
  }) async {
    var query = _client
        .from('transactions')
        .select('*, categories(*), wallets(*)')
        .eq('user_id', userId)
        .eq('is_deleted', false);

    if (dateFrom != null) {
      query = query.gte('date', dateFrom.toIso8601String());
    }
    if (dateTo != null) {
      query = query.lte('date', dateTo.toIso8601String());
    }
    if (categoryId != null) query = query.eq('category_id', categoryId);
    if (type != null) query = query.eq('type', type);
    if (projectTag != null) query = query.eq('project_tag', projectTag);

    final data = await query.order('date', ascending: false);
    return data.map((e) => TransactionModel.fromJson(e)).toList();
  }

  Future<void> softDelete(String id) async {
    await _client
        .from('transactions')
        .update({
          'is_deleted': true,
          'deleted_at': DateTime.now().toIso8601String(),
        })
        .eq('id', id);
  }

  Future<Map<String, dynamic>> getMonthlySummary(
    String userId,
    DateTime month,
  ) async {
    final data = await _client
        .from('v_monthly_summary')
        .select()
        .eq('user_id', userId)
        .eq('month', '${month.year}-${month.month.toString().padLeft(2, '0')}')
        .single();
    return data;
  }

  Future<List<Map<String, dynamic>>> getCategorySpending(
    String userId,
    DateTime month,
  ) async {
    final data = await _client
        .from('v_category_spending_current_month')
        .select()
        .eq('user_id', userId);
    return data;
  }

  // ... insert, update, getById follow standard pattern
}
```

### Step 5: Specialized methods (examples)

```dart
// SubscriptionRemoteDs.getUpcoming
Future<List<SubscriptionModel>> getUpcoming(String userId, int days) async {
  final cutoff = DateTime.now().add(Duration(days: days));
  final data = await _client
      .from('subscriptions')
      .select()
      .eq('user_id', userId)
      .eq('is_active', true)
      .lte('next_renewal_date', cutoff.toIso8601String())
      .order('next_renewal_date');
  return data.map((e) => SubscriptionModel.fromJson(e)).toList();
}

// InstallmentRemoteDs.getActive
Future<List<InstallmentModel>> getActive(String userId) async {
  final data = await _client
      .from('installments')
      .select()
      .eq('user_id', userId)
      .eq('is_completed', false)
      .order('end_date');
  return data.map((e) => InstallmentModel.fromJson(e)).toList();
}

// SavingsGoalRemoteDs.contribute
Future<SavingsGoalModel> contribute(String id, double amount) async {
  final current = await getById(id);
  final data = await _client
      .from('savings_goals')
      .update({'current_amount': current.currentAmount + amount})
      .eq('id', id)
      .select()
      .single();
  return SavingsGoalModel.fromJson(data);
}

// ShoppingListRemoteDs.markPurchased
Future<ShoppingItemModel> markPurchased(String id, double actualPrice) async {
  final data = await _client
      .from('shopping_list')
      .update({
        'is_purchased': true,
        'actual_price': actualPrice,
        'purchased_at': DateTime.now().toIso8601String(),
      })
      .eq('id', id)
      .select()
      .single();
  return ShoppingItemModel.fromJson(data);
}

// ImpulseBuyRemoteDs.decide
Future<ImpulseBuyModel> decide(String id, ImpulseDecision decision) async {
  final data = await _client
      .from('impulse_buys')
      .update({
        'decision': decision.toJson(),
        'decided_at': DateTime.now().toIso8601String(),
      })
      .eq('id', id)
      .select()
      .single();
  return ImpulseBuyModel.fromJson(data);
}
```

### Step 6: Verify

1. Run `flutter analyze lib/data/datasources/remote/` — zero errors
2. Verify all 11 files import their respective models
3. Verify no file imports `service_role` or exposes secrets
4. Verify all queries include user_id scoping

## Validation Checklist

- [ ] Directory `lib/data/datasources/remote/` exists
- [ ] 11 datasource files created
- [ ] Each class takes `SupabaseClient` as constructor parameter
- [ ] All insert methods use `.select().single()` (select-after-insert)
- [ ] Transaction soft-delete sets `is_deleted` + `deleted_at`
- [ ] Transaction getAll joins `categories(*)` and `wallets(*)`
- [ ] Transaction getAll supports all 5 optional filters
- [ ] getMonthlySummary queries `v_monthly_summary`
- [ ] getCategorySpending queries `v_category_spending_current_month`
- [ ] Profile uses `.eq('id', userId)` not `.eq('user_id', userId)`
- [ ] Shopping list uses table name `shopping_list` (not `shopping_items`)
- [ ] All list methods return empty list (not null) when no results
- [ ] No service_role key usage
- [ ] `flutter analyze` reports zero errors

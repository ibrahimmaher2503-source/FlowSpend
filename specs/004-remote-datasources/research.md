# Research: Remote Datasources

**Branch**: `004-remote-datasources` | **Date**: 2026-02-23

## R-001: Datasource Class Pattern (No Base Class vs Abstract Base)

**Decision**: No shared base class. Each datasource is a standalone class.

**Rationale**: Constitution Principle VII (Simplicity) — a base class with generics
for `getAll<T>`, `getById<T>`, etc. would save ~20 lines per file but adds
abstraction complexity and makes each file harder to understand in isolation.
With 11 classes averaging ~100 lines each, the total duplication is minor and
each file remains fully self-documenting.

**Alternatives considered**:
- `BaseRemoteDs<T>` with generic CRUD → Rejected: requires complex generic
  type constraints for fromJson factories; breaks when methods diverge
  (e.g., softDelete vs delete, contribute, markPurchased)
- Mixin for common CRUD → Rejected: same generic complexity, less readable

---

## R-002: Table Names (Dart Model → Supabase Table Mapping)

**Decision**: Use exact table names from the deployed database schema.

| Dart Model | Supabase Table | Notes |
|------------|---------------|-------|
| TransactionModel | `transactions` | Core table |
| WalletModel | `wallets` | |
| CategoryModel | `categories` | |
| ProfileModel | `profiles` | Single row per user |
| SubscriptionModel | `subscriptions` | |
| InstallmentModel | `installments` | |
| AssetModel | `assets` | |
| SavingsGoalModel | `savings_goals` | |
| RecurringTransactionModel | `recurring_transactions` | |
| ShoppingItemModel | `shopping_list` | Note: table name differs from model name |
| ImpulseBuyModel | `impulse_buys` | |

**Views used by datasources**:
| View | Used By | Returns |
|------|---------|---------|
| `v_monthly_summary` | TransactionRemoteDs.getMonthlySummary | Map<String, dynamic> |
| `v_category_spending_current_month` | TransactionRemoteDs.getCategorySpending | List<Map<String, dynamic>> |

**Rationale**: Table names were confirmed from the data-model.md in spec 001.
The `shopping_list` table name is notable — model is `ShoppingItemModel` but
the DB table is `shopping_list`, not `shopping_items`.

---

## R-003: Select-After-Insert Pattern

**Decision**: Use `.select()` chained after `.insert()` to return the created
record with server-generated fields.

```dart
final data = await _client
    .from('transactions')
    .insert(model.toJson()..remove('id'))
    .select()
    .single();
return TransactionModel.fromJson(data);
```

**Rationale**: Supabase PostgREST supports `Prefer: return=representation` via
the `.select()` chain. This avoids a second round-trip to fetch the created
record. The `id` field is removed from the insert payload to let the DB
generate the UUID via `DEFAULT gen_random_uuid()`.

**Alternatives considered**:
- Insert then separate select → Rejected: unnecessary extra round-trip
- Return input model as-is → Rejected: misses server-generated `created_at`,
  `updated_at`, and any default values

---

## R-004: Soft Delete Implementation

**Decision**: Transaction soft-delete uses `.update()` to set `is_deleted = true`
and `deleted_at = DateTime.now().toIso8601String()`. All other entities use
hard `.delete()`.

**Rationale**: Constitution Principle III explicitly states "Transactions MUST
only be soft-deleted." Other entities (wallets, categories, etc.) have no such
constraint and use standard hard delete. The `getAll` query for transactions
filters with `.eq('is_deleted', false)` by default.

---

## R-005: Filter Strategy for Transaction getAll

**Decision**: Use optional named parameters with conditional `.eq()` / `.gte()` /
`.lte()` chaining. Only apply filters when the parameter is non-null.

```dart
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

  if (dateFrom != null) query = query.gte('date', dateFrom.toIso8601String());
  if (dateTo != null) query = query.lte('date', dateTo.toIso8601String());
  if (categoryId != null) query = query.eq('category_id', categoryId);
  if (type != null) query = query.eq('type', type);
  if (projectTag != null) query = query.eq('project_tag', projectTag);

  final data = await query.order('date', ascending: false);
  return data.map((e) => TransactionModel.fromJson(e)).toList();
}
```

**Rationale**: Supabase's query builder supports fluent chaining. Conditional
application keeps the code simple and avoids building raw SQL strings.

---

## R-006: Profile Datasource (Single-Row Entity)

**Decision**: Profile uses `.eq('id', userId).single()` instead of
`.eq('user_id', userId)` because the profile's `id` IS the user's auth UUID
(set by the trigger on auth.users INSERT).

**Rationale**: The profiles table has `id` as PK referencing `auth.users.id`.
There is no separate `user_id` column — the `id` column serves both purposes.

---

## R-007: Savings Goal Contribute Method

**Decision**: The `contribute` method directly updates `current_amount` using
a Supabase RPC call or arithmetic update. The DB trigger handles setting
`is_completed` when `current_amount >= target_amount`.

**Rationale**: The datasource layer is responsible for the remote mutation only.
The repository layer will create the corresponding savings transaction and
call contribute. Using direct SQL update via RPC avoids race conditions on
the running total.

**Implementation**: Since Supabase PostgREST doesn't support atomic increment
natively, we'll fetch + compute + update. The DB trigger on savings_goals
handles the `is_completed` flag atomically.

---

## R-008: Constructor Dependency Pattern

**Decision**: Each datasource takes `SupabaseClient` as a constructor parameter
stored as `_client`. No Riverpod providers in the datasource layer — providers
will be created in the repository feature.

```dart
class TransactionRemoteDs {
  final SupabaseClient _client;
  TransactionRemoteDs(this._client);
  // ...
}
```

**Rationale**: Clean separation — datasources are pure Dart classes with no
framework dependencies beyond supabase_flutter. This makes them testable
with a mock SupabaseClient without needing Riverpod test infrastructure.

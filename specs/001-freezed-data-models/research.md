# Research: Freezed Data Models

**Branch**: `001-freezed-data-models` | **Date**: 2026-02-23

## R-001: JSON Key Mapping Strategy (camelCase ↔ snake_case)

**Decision**: Add a `build.yaml` at project root with `field_rename: snake` for
`json_serializable`.

**Rationale**: Supabase PostgreSQL uses snake_case column names (`user_id`,
`created_at`, `wallet_id`). Dart convention is camelCase (`userId`, `createdAt`,
`walletId`). A global `build.yaml` config applies the mapping to all models
automatically, avoiding 100+ individual `@JsonKey(name: ...)` annotations.

**Alternatives considered**:
- Per-field `@JsonKey(name: 'snake_case')` — rejected: verbose, error-prone, violates
  Principle VII (Simplicity).
- Custom `JsonConverter` — rejected: over-engineered for a standard naming convention.

**build.yaml content**:
```yaml
targets:
  $default:
    builders:
      json_serializable:
        options:
          field_rename: snake
          explicit_to_json: true
```

`explicit_to_json: true` ensures nested enum fields call their `toJson()` method
during serialization rather than relying on implicit `toString()`.

---

## R-002: Enum Unknown Fallback Strategy

**Decision**: Add an `unknown` variant as the last value in each of the 10 enums
(9 existing + 1 new `InstallmentProvider`).
Update `fromJson()` to use `unknown` as the `orElse` fallback.

**Rationale**: Per clarification session (2026-02-23), unrecognized backend values
must deserialize to `unknown` instead of throwing. This prevents runtime crashes
when the backend adds new enum values before the app is updated.

**Alternatives considered**:
- Throw on unknown — rejected: crashes the app for offline-first users who can't
  immediately update.
- Store raw string alongside enum — rejected: doubles storage and complicates the
  model for a rare edge case.

**Implementation pattern**:
```dart
enum WalletType {
  cash,
  bank,
  mobileWallet,
  unknown; // fallback

  String toJson() => name;

  static WalletType fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => WalletType.unknown,
    );
  }
  // ... toArabicLabel and color handle unknown with sensible defaults
}
```

---

## R-003: Existing Model Field Corrections

**Decision**: Rewrite all 12 model files to match the actual database schema SQL
provided by the developer. The DB schema is the definitive source of truth.

**Rationale**: The existing models were scaffolded with placeholder fields. Every
model has field mismatches — wrong names, missing fields, or extra fields that
don't exist in the schema.

**Key corrections per model**:

| Model | Fields to Remove | Fields to Add/Rename |
|-------|-----------------|---------------------|
| TransactionModel | title, notes, isRecurring, location, attachments, tagIds, syncStatus | toWalletId, description, note, projectTag, isReimbursable, reimbursedAt, reimbursedBy, subscriptionId, installmentId, savingsGoalId, receiptUrl, locationLat, locationLng, locationName, mood, rawSms, isDeleted, deletedAt, updatedAt |
| SubscriptionModel | amount, nextDueDate, walletId, isAutoPay | cost, nextRenewalDate, logoUrl, lastUsedDate, notes, updatedAt |
| InstallmentModel | monthlyAmount, nextDueDate, categoryId, isPaid | monthlyInstallment, totalInstallments, paidInstallments, dayOfMonth, provider(enum), reminderDays, notes, isCompleted, updatedAt |
| AssetModel | currentValue, originalValue, depreciationRate | purchasePrice, lifespanMonths, quantity, currentMarketValue, lastValueUpdate, imageUrl, updatedAt |
| SavingsGoalModel | categoryId, isAchieved | nameAr, monthlyTarget, imageUrl, isCompleted, completedAt, autoContribute, updatedAt |
| RecurringTransactionModel | transactionType, title | type, description, dayOfMonth, lastRunDate, autoAdd, updatedAt |
| ShoppingItemModel | expectedPrice | estimatedPrice, actualPrice, projectTag, purchasedAt, walletId, notes |
| ImpulseBuyModel | amount, date, actualPurchaseDate, notes | estimatedPrice, url, imageUrl, reason, addedAt, decisionDate, decidedAt |
| ProfileModel | (minor) | financeScore int not double, includeDepreciation default false, salary/salaryDate/monthlyLimit non-nullable with defaults, add updatedAt |
| WalletModel | (minor) | add updatedAt |
| CategoryModel | (minor) | add updatedAt |
| NetWorthModel | (none) | (fields already correct) |

---

## R-004: DateTime Handling

**Decision**: Use `DateTime` (non-nullable) for required date fields and `DateTime?`
for optional ones. Rely on `json_serializable` default ISO 8601 parsing.

**Rationale**: Supabase returns ISO 8601 strings with timezone (e.g.,
`2025-01-20T14:30:00+02:00`). The `json_serializable` package automatically handles
`DateTime.parse()` for deserialization and `.toIso8601String()` for serialization.
No custom converter needed.

---

## R-005: Nullable vs Default-Zero Monetary Fields

**Decision**: Match DB schema exactly. Fields with `DEFAULT 0` use `double @Default(0)`.
Fields that are truly nullable (no default) use `double?`.

**Rationale**: The DB schema distinguishes between fields that default to zero
(salary, monthlyLimit, monthlyBudget, currentAmount, etc.) and fields that are
truly nullable (estimatedPrice, actualPrice in shopping_list/impulse_buys). The
Dart models must match to avoid insert/update mismatches.

**Nullable monetary fields** (use `double?`): estimatedPrice, actualPrice (shopping_list,
impulse_buys).

**Default-zero monetary fields** (use `double @Default(0)`): salary, monthlyLimit,
balance, monthlyBudget, paidAmount, currentAmount, monthlyTarget, currentMarketValue,
and all NetWorth fields.

---

## R-006: NetWorth Model Structure

**Decision**: NetWorthModel is a view-only DTO with no `id`, `userId`, or
`createdAt`. All 5 fields have `@Default(0)`.

**Rationale**: The database has a `v_net_worth` view (not a table). It's a computed
snapshot queried with `.eq('user_id', userId).single()`. The model doesn't need
persistence fields — it's always fetched fresh.

---

## R-007: Supabase Schema Status

**Decision**: Proceed with model creation based on the developer-provided database
schema SQL as the definitive source of truth. The Supabase project
(`srjsvwgbkgsxohvmzzoc`) currently has an empty `public` schema — the SQL will be
applied as a migration in a separate task.

**Rationale**: The developer provided the complete database schema including all 14
tables, 7 views, triggers, RLS policies, indexes, seed data, and functions. This is
more authoritative than the CLAUDE.md summary. Models must match the SQL exactly.

---

## R-008: DB Schema Analysis — Additional Discoveries

**Decision**: Incorporate all fields and types from the actual DB schema SQL that
were missing from CLAUDE.md Section 7.

**Key findings**:

1. **New enum `installment_provider`**: DB defines `('valu', 'aman', 'bank', 'other')`.
   CLAUDE.md listed `provider` as a free-text field. Create new enum file
   `lib/core/enums/installment_provider.dart`.

2. **`updated_at` on most tables**: 9 of 12 tables have `updated_at TIMESTAMPTZ` with
   auto-set triggers. Only `shopping_list` and `impulse_buys` lack it. Critical for
   offline-first conflict resolution (last-write-wins).

3. **`notes` field on multiple tables**: subscriptions, installments, assets,
   shopping_list all have a `notes TEXT` field not listed in CLAUDE.md Section 7.

4. **`image_url` on assets**: Not in CLAUDE.md but present in DB schema.

5. **`reimbursed_at` + `reimbursed_by`**: Transaction table uses `reimbursed_at`
   (past tense) not `reimburse_at`, and includes `reimbursed_by TEXT`.

6. **`reminder_days` on installments**: Parallels subscriptions' reminder_days.

7. **`installments.end_date` is NOT NULL**: Required field, not optional.

8. **`recurring_transactions.next_date` is NOT NULL**: Required field.

9. **`profiles.finance_score` is INT**: Not double/decimal.

10. **`profiles.include_depreciation` DEFAULT FALSE**: Not TRUE.

11. **Enum value mapping**: DB uses `mobile_wallet` and `real_estate` (snake_case)
    but Dart uses `mobileWallet` and `realEstate` (camelCase). These need explicit
    `@JsonValue` annotations since `build.yaml` field_rename doesn't affect enum values.

---

## R-009: Enum Value Serialization (snake_case DB values)

**Decision**: Use `@JsonValue('snake_case_value')` annotation on enum variants where
the Dart name differs from the DB enum value.

**Rationale**: `build.yaml`'s `field_rename: snake` only transforms JSON *field keys*,
not enum *values*. Two enums have mismatched names:

| Enum | Dart Variant | DB Value | Needs @JsonValue |
|------|-------------|----------|-----------------|
| WalletType | `mobileWallet` | `mobile_wallet` | Yes |
| AssetType | `realEstate` | `real_estate` | Yes |

All other enum variants are single lowercase words that match between Dart and DB
(e.g., `cash` ↔ `'cash'`, `monthly` ↔ `'monthly'`).

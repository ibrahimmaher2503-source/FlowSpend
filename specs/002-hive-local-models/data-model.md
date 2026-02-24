# Data Model: Hive Local Models

**Branch**: `002-hive-local-models` | **Date**: 2026-02-23
**Source of truth**: Freezed models from feature 001-freezed-data-models

## Overview

4 Hive models for local offline storage. Each model uses `@HiveType` and
`@HiveField` annotations for automatic adapter generation via `hive_generator`.

Conversion pattern: `FreezedModel.toJson()` → `HiveModel.fromMap()` → Hive
storage → `HiveModel.toMap()` → `FreezedModel.fromJson()`.

---

## Entities

### 1. HiveTransaction — HiveType(0)

**Mirrors**: `TransactionModel` (29 fields) | **Box**: `transactions`

| HiveField | Field Name | Dart Type | Notes |
|-----------|-----------|-----------|-------|
| 0 | id | String | UUID |
| 1 | userId | String | RLS key |
| 2 | walletId | String? | FK → wallets |
| 3 | categoryId | String? | FK → categories |
| 4 | toWalletId | String? | Transfer destination |
| 5 | amount | double | Always positive |
| 6 | type | String | Enum as string (TransactionType) |
| 7 | description | String? | Short label |
| 8 | note | String? | Longer user note |
| 9 | date | DateTime | Transaction date |
| 10 | projectTag | String? | Project grouping |
| 11 | isReimbursable | bool | Budget exclusion flag |
| 12 | reimbursedAt | DateTime? | When reimbursed |
| 13 | reimbursedBy | String? | Who reimbursed |
| 14 | subscriptionId | String? | FK → subscriptions |
| 15 | installmentId | String? | FK → installments |
| 16 | recurringId | String? | FK → recurring_transactions |
| 17 | savingsGoalId | String? | FK → savings_goals |
| 18 | receiptUrl | String? | Storage path |
| 19 | locationLat | double? | Latitude |
| 20 | locationLng | double? | Longitude |
| 21 | locationName | String? | Place name |
| 22 | mood | String? | Enum as string (MoodType) |
| 23 | source | String | Enum as string (TransactionSource) |
| 24 | rawSms | String? | Original SMS text |
| 25 | isDeleted | bool | Soft-delete flag |
| 26 | deletedAt | DateTime? | Soft-delete timestamp |
| 27 | createdAt | DateTime? | Creation timestamp |
| 28 | updatedAt | DateTime? | Last update timestamp |

---

### 2. HiveWallet — HiveType(1)

**Mirrors**: `WalletModel` (13 fields) | **Box**: `wallets`

| HiveField | Field Name | Dart Type | Notes |
|-----------|-----------|-----------|-------|
| 0 | id | String | UUID |
| 1 | userId | String | RLS key |
| 2 | name | String | Display name |
| 3 | nameAr | String? | Arabic name |
| 4 | balance | double | Trigger-managed |
| 5 | type | String | Enum as string (WalletType) |
| 6 | icon | String? | Emoji |
| 7 | color | String? | Hex string |
| 8 | isHidden | bool | Visibility flag |
| 9 | isActive | bool | Active flag |
| 10 | sortOrder | int | Display order |
| 11 | createdAt | DateTime? | Creation timestamp |
| 12 | updatedAt | DateTime? | Last update timestamp |

---

### 3. HiveCategory — HiveType(2)

**Mirrors**: `CategoryModel` (12 fields) | **Box**: `categories`

| HiveField | Field Name | Dart Type | Notes |
|-----------|-----------|-----------|-------|
| 0 | id | String | UUID |
| 1 | userId | String | RLS key |
| 2 | name | String | Display name |
| 3 | nameAr | String? | Arabic name |
| 4 | icon | String? | Emoji |
| 5 | color | String? | Hex string |
| 6 | type | String | Enum as string (CategoryType) |
| 7 | monthlyBudget | double | Budget amount |
| 8 | isSystem | bool | Default category flag |
| 9 | sortOrder | int | Display order |
| 10 | createdAt | DateTime? | Creation timestamp |
| 11 | updatedAt | DateTime? | Last update timestamp |

---

### 4. HiveSyncQueueItem — HiveType(3)

**Purpose**: Offline change queue entry | **Box**: `syncQueue`

| HiveField | Field Name | Dart Type | Notes |
|-----------|-----------|-----------|-------|
| 0 | id | String | Unique queue item ID |
| 1 | table | String | Target table name (e.g., 'transactions') |
| 2 | operation | String | CRUD operation: 'insert', 'update', 'delete' |
| 3 | payload | String | Full entity JSON, encoded as string |
| 4 | createdAt | DateTime | When the change was queued |
| 5 | retryCount | int | Number of failed sync attempts |

---

## Conversion Methods

### toMap() — Hive → Freezed-compatible Map

Each Hive model provides a `toMap()` method that returns
`Map<String, dynamic>` with **snake_case keys** matching the Freezed
model's `fromJson()` expectations.

Key conversions:
- Enum fields (String in Hive) → passed as-is (Freezed `fromJson` handles
  string-to-enum via custom `fromJson` on each enum)
- DateTime fields → converted to ISO 8601 string via `.toIso8601String()`
- Nullable fields → included as null (not omitted)

### fromMap() — Freezed-compatible Map → Hive

Each Hive model provides a `fromMap(Map<String, dynamic> map)` factory
that accepts the output of `FreezedModel.toJson()`.

Key conversions:
- Enum strings → stored as-is (String in Hive)
- DateTime ISO 8601 strings → parsed via `DateTime.parse()`
- Nullable fields → preserved as null if absent

---

## Relationship to Freezed Models

```
TransactionModel ←→ HiveTransaction
    .toJson()    →  HiveTransaction.fromMap(json)
    .fromJson()  ←  hiveTransaction.toMap()

WalletModel ←→ HiveWallet
    .toJson()    →  HiveWallet.fromMap(json)
    .fromJson()  ←  hiveWallet.toMap()

CategoryModel ←→ HiveCategory
    .toJson()    →  HiveCategory.fromMap(json)
    .fromJson()  ←  hiveCategory.toMap()

HiveSyncQueueItem — standalone (no Freezed counterpart)
```

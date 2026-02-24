# Data Model: Remote Datasources

**Branch**: `004-remote-datasources` | **Date**: 2026-02-23

## Overview

This feature creates 11 remote datasource classes. No new data entities are
introduced — all models already exist in `lib/data/models/`. This document
defines the method signatures for each datasource class.

## Datasource Classes

### 1. TransactionRemoteDs

**Table**: `transactions` | **Model**: TransactionModel | **File**: `transaction_remote_ds.dart`

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| getAll | userId, {dateFrom?, dateTo?, categoryId?, type?, projectTag?} | `List<TransactionModel>` | Joins categories(*), wallets(*); filters is_deleted=false; orders by date desc |
| getById | id | `TransactionModel` | .single() |
| insert | TransactionModel | `TransactionModel` | Select-after-insert; removes id from payload |
| update | TransactionModel | `TransactionModel` | Select-after-update; matches by id |
| softDelete | id | `void` | Sets is_deleted=true, deleted_at=now |
| getMonthlySummary | userId, month (DateTime) | `Map<String, dynamic>` | Queries v_monthly_summary view |
| getCategorySpending | userId, month (DateTime) | `List<Map<String, dynamic>>` | Queries v_category_spending_current_month view |

---

### 2. WalletRemoteDs

**Table**: `wallets` | **Model**: WalletModel | **File**: `wallet_remote_ds.dart`

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| getAll | userId | `List<WalletModel>` | Orders by sort_order asc |
| getById | id | `WalletModel` | .single() |
| insert | WalletModel | `WalletModel` | Select-after-insert |
| update | WalletModel | `WalletModel` | Select-after-update |
| delete | id | `void` | Hard delete |

---

### 3. CategoryRemoteDs

**Table**: `categories` | **Model**: CategoryModel | **File**: `category_remote_ds.dart`

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| getAll | userId | `List<CategoryModel>` | Orders by sort_order asc |
| getById | id | `CategoryModel` | .single() |
| insert | CategoryModel | `CategoryModel` | Select-after-insert |
| update | CategoryModel | `CategoryModel` | Select-after-update |
| delete | id | `void` | Hard delete |

---

### 4. ProfileRemoteDs

**Table**: `profiles` | **Model**: ProfileModel | **File**: `profile_remote_ds.dart`

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| get | userId | `ProfileModel` | Uses .eq('id', userId).single() — profile.id IS the auth user ID |
| update | ProfileModel | `ProfileModel` | Select-after-update; matches by id |
| updateFinanceScore | userId, score (int) | `void` | Updates only finance_score column |

---

### 5. SubscriptionRemoteDs

**Table**: `subscriptions` | **Model**: SubscriptionModel | **File**: `subscription_remote_ds.dart`

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| getAll | userId | `List<SubscriptionModel>` | Orders by next_renewal_date asc |
| getById | id | `SubscriptionModel` | .single() |
| insert | SubscriptionModel | `SubscriptionModel` | Select-after-insert |
| update | SubscriptionModel | `SubscriptionModel` | Select-after-update |
| delete | id | `void` | Hard delete |
| getUpcoming | userId, days (int) | `List<SubscriptionModel>` | Filters: is_active=true AND next_renewal_date <= now + days |

---

### 6. InstallmentRemoteDs

**Table**: `installments` | **Model**: InstallmentModel | **File**: `installment_remote_ds.dart`

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| getAll | userId | `List<InstallmentModel>` | Orders by end_date asc |
| getById | id | `InstallmentModel` | .single() |
| insert | InstallmentModel | `InstallmentModel` | Select-after-insert |
| update | InstallmentModel | `InstallmentModel` | Select-after-update |
| delete | id | `void` | Hard delete |
| getActive | userId | `List<InstallmentModel>` | Filters: is_completed=false; orders by end_date asc |

---

### 7. AssetRemoteDs

**Table**: `assets` | **Model**: AssetModel | **File**: `asset_remote_ds.dart`

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| getAll | userId | `List<AssetModel>` | Orders by created_at desc |
| getById | id | `AssetModel` | .single() |
| insert | AssetModel | `AssetModel` | Select-after-insert |
| update | AssetModel | `AssetModel` | Select-after-update |
| delete | id | `void` | Hard delete |
| updateMarketValue | id, value (double) | `void` | Updates current_market_value and last_value_update=now |

---

### 8. SavingsGoalRemoteDs

**Table**: `savings_goals` | **Model**: SavingsGoalModel | **File**: `savings_goal_remote_ds.dart`

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| getAll | userId | `List<SavingsGoalModel>` | Orders by created_at desc |
| getById | id | `SavingsGoalModel` | .single() |
| insert | SavingsGoalModel | `SavingsGoalModel` | Select-after-insert |
| update | SavingsGoalModel | `SavingsGoalModel` | Select-after-update |
| delete | id | `void` | Hard delete |
| contribute | id, amount (double) | `SavingsGoalModel` | Fetches current, adds amount, updates current_amount; returns updated model |

---

### 9. RecurringRemoteDs

**Table**: `recurring_transactions` | **Model**: RecurringTransactionModel | **File**: `recurring_remote_ds.dart`

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| getAll | userId | `List<RecurringTransactionModel>` | Orders by next_date asc |
| getById | id | `RecurringTransactionModel` | .single() |
| insert | RecurringTransactionModel | `RecurringTransactionModel` | Select-after-insert |
| update | RecurringTransactionModel | `RecurringTransactionModel` | Select-after-update |
| delete | id | `void` | Hard delete |

---

### 10. ShoppingListRemoteDs

**Table**: `shopping_list` | **Model**: ShoppingItemModel | **File**: `shopping_list_remote_ds.dart`

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| getAll | userId | `List<ShoppingItemModel>` | Orders by priority desc, created_at desc |
| getById | id | `ShoppingItemModel` | .single() |
| insert | ShoppingItemModel | `ShoppingItemModel` | Select-after-insert |
| update | ShoppingItemModel | `ShoppingItemModel` | Select-after-update |
| delete | id | `void` | Hard delete |
| markPurchased | id, actualPrice (double) | `ShoppingItemModel` | Sets is_purchased=true, actual_price, purchased_at=now; returns updated |

---

### 11. ImpulseBuyRemoteDs

**Table**: `impulse_buys` | **Model**: ImpulseBuyModel | **File**: `impulse_buy_remote_ds.dart`

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| getAll | userId | `List<ImpulseBuyModel>` | Orders by added_at desc |
| getById | id | `ImpulseBuyModel` | .single() |
| insert | ImpulseBuyModel | `ImpulseBuyModel` | Select-after-insert |
| update | ImpulseBuyModel | `ImpulseBuyModel` | Select-after-update |
| delete | id | `void` | Hard delete |
| decide | id, decision (ImpulseDecision) | `ImpulseBuyModel` | Sets decision, decided_at=now; returns updated |

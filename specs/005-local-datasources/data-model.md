# Data Model: Local Datasources

**Feature**: 005-local-datasources
**Date**: 2026-02-23

## Overview

Three local datasource classes wrapping Hive box operations. Each class manages a single Hive box and operates on Hive model types (not Freezed models). The repository layer handles conversion between Hive and Freezed models.

---

## TransactionLocalDs

**File**: `lib/data/datasources/local/transaction_local_ds.dart`
**Box**: `HiveConfig.transactionsBox` ("transactions")
**Model**: `HiveTransaction` (HiveType 0)
**Imports**: `hive_flutter`, `../../hive/hive_transaction.dart`, `../../../core/config/hive_config.dart`

### Methods

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| `getAll` | — | `Future<List<HiveTransaction>>` | Returns `box.values.toList()` |
| `insert` | `HiveTransaction transaction` | `Future<void>` | `box.put(transaction.id, transaction)` |
| `update` | `HiveTransaction transaction` | `Future<void>` | `box.put(transaction.id, transaction)` (same as insert — Hive put is upsert) |
| `delete` | `String id` | `Future<void>` | `box.delete(id)` |
| `getByDateRange` | `DateTime from, DateTime to` | `Future<List<HiveTransaction>>` | Filters `box.values` where `date >= from && date <= to` |

---

## WalletLocalDs

**File**: `lib/data/datasources/local/wallet_local_ds.dart`
**Box**: `HiveConfig.walletsBox` ("wallets")
**Model**: `HiveWallet` (HiveType 1)
**Imports**: `hive_flutter`, `../../hive/hive_wallet.dart`, `../../../core/config/hive_config.dart`

### Methods

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| `getAll` | — | `Future<List<HiveWallet>>` | Returns `box.values.toList()` |
| `getById` | `String id` | `Future<HiveWallet?>` | Returns `box.get(id)` — nullable on cache miss |
| `insert` | `HiveWallet wallet` | `Future<void>` | `box.put(wallet.id, wallet)` |
| `update` | `HiveWallet wallet` | `Future<void>` | `box.put(wallet.id, wallet)` |
| `delete` | `String id` | `Future<void>` | `box.delete(id)` |

---

## SyncQueueDs

**File**: `lib/data/datasources/local/sync_queue_ds.dart`
**Box**: `HiveConfig.syncQueueBox` ("syncQueue")
**Model**: `HiveSyncQueueItem` (HiveType 3)
**Imports**: `hive_flutter`, `../../hive/hive_sync_queue_item.dart`, `../../../core/config/hive_config.dart`

### Methods

| Method | Parameters | Returns | Notes |
|--------|-----------|---------|-------|
| `addToQueue` | `HiveSyncQueueItem item` | `Future<void>` | `box.put(item.id, item)` |
| `getAll` | — | `Future<List<HiveSyncQueueItem>>` | Returns `box.values.toList()` |
| `remove` | `String id` | `Future<void>` | `box.delete(id)` |
| `clear` | — | `Future<void>` | `box.clear()` — removes all entries |
| `getPending` | — | `Future<List<HiveSyncQueueItem>>` | Filters `box.values` where `retryCount < 3`, sorted by `createdAt` ascending |

---

## Shared Pattern: Lazy Box Opening

Each datasource class has a private helper:

```
_openBox() → Future<Box<T>>
  if Hive.isBoxOpen(boxName) → return Hive.box<T>(boxName)
  else → return Hive.openBox<T>(boxName)
```

Every public method calls `_openBox()` before operating on the box.

---

## Import Map

| Datasource | Imports |
|-----------|---------|
| TransactionLocalDs | `hive_flutter`, `hive_transaction.dart`, `hive_config.dart` |
| WalletLocalDs | `hive_flutter`, `hive_wallet.dart`, `hive_config.dart` |
| SyncQueueDs | `hive_flutter`, `hive_sync_queue_item.dart`, `hive_config.dart` |

No datasource imports another datasource. No cross-dependencies.

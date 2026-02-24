# Quickstart: Local Datasources

**Feature**: 005-local-datasources
**Date**: 2026-02-23

## Implementation Templates

### Template 1: Standard Local Datasource (Wallet)

```dart
import 'package:hive_flutter/hive_flutter.dart';

import '../../hive/hive_wallet.dart';
import '../../../core/config/hive_config.dart';

class WalletLocalDs {
  Future<Box<HiveWallet>> _openBox() async {
    if (Hive.isBoxOpen(HiveConfig.walletsBox)) {
      return Hive.box<HiveWallet>(HiveConfig.walletsBox);
    }
    return Hive.openBox<HiveWallet>(HiveConfig.walletsBox);
  }

  Future<List<HiveWallet>> getAll() async {
    final box = await _openBox();
    return box.values.toList();
  }

  Future<HiveWallet?> getById(String id) async {
    final box = await _openBox();
    return box.get(id);
  }

  Future<void> insert(HiveWallet wallet) async {
    final box = await _openBox();
    await box.put(wallet.id, wallet);
  }

  Future<void> update(HiveWallet wallet) async {
    final box = await _openBox();
    await box.put(wallet.id, wallet);
  }

  Future<void> delete(String id) async {
    final box = await _openBox();
    await box.delete(id);
  }
}
```

### Template 2: Local Datasource with Filtering (Transaction)

```dart
// Additional method beyond standard CRUD:
Future<List<HiveTransaction>> getByDateRange(
  DateTime from,
  DateTime to,
) async {
  final box = await _openBox();
  return box.values
      .where((t) =>
          !t.date.isBefore(from) && !t.date.isAfter(to))
      .toList();
}
```

### Template 3: Queue Datasource with Pending Filter (SyncQueue)

```dart
// Key differences from standard CRUD:
// 1. addToQueue instead of insert (domain naming)
// 2. clear() wipes entire box
// 3. getPending() filters by retryCount and sorts by createdAt

Future<List<HiveSyncQueueItem>> getPending() async {
  final box = await _openBox();
  final pending = box.values
      .where((item) => item.retryCount < 3)
      .toList()
    ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  return pending;
}

Future<void> clear() async {
  final box = await _openBox();
  await box.clear();
}
```

---

## Key Patterns

### Lazy Box Opening
Every public method calls `_openBox()` first. This is idempotent — calling it multiple times is safe.

### Key-Based Storage
All entities use their `id` as the Hive box key:
- `box.put(entity.id, entity)` for insert/update
- `box.get(id)` for lookup
- `box.delete(id)` for removal

### No Model Conversion in Datasource
Datasources accept and return Hive models only. The repository layer converts:
- Remote → Hive: `HiveTransaction.fromMap(freezedModel.toJson())`
- Hive → Freezed: `TransactionModel.fromJson(hiveModel.toMap())`

---

## Validation Checklist

1. [ ] `lib/data/datasources/local/` directory exists
2. [ ] `transaction_local_ds.dart` created with 5 methods
3. [ ] `wallet_local_ds.dart` created with 5 methods
4. [ ] `sync_queue_ds.dart` created with 5 methods
5. [ ] All files import `hive_flutter`
6. [ ] All files import `hive_config.dart`
7. [ ] All files import their respective Hive model
8. [ ] No file imports another datasource
9. [ ] No `print()` statements
10. [ ] No Riverpod imports
11. [ ] No Flutter framework imports (only `hive_flutter`)
12. [ ] Box names use `HiveConfig` constants
13. [ ] `getPending()` filters `retryCount < 3`
14. [ ] `getPending()` sorts by `createdAt` ascending
15. [ ] `getByDateRange()` uses inclusive bounds
16. [ ] `flutter analyze lib/data/datasources/local/` — zero errors

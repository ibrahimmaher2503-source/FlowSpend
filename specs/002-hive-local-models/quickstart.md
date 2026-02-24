# Quickstart: Hive Local Models

**Branch**: `002-hive-local-models` | **Date**: 2026-02-23

## Prerequisites

- Flutter SDK ^3.5.0 installed
- Feature 001 (Freezed data models) completed — all 12 models with snake_case JSON keys
- Dependencies: hive ^2.2.3, hive_flutter ^1.1.0, hive_generator ^2.0.1

## Implementation Order

### Step 1: Create `lib/data/hive/` directory

Create the directory and 4 model files:
- `hive_transaction.dart`
- `hive_wallet.dart`
- `hive_category.dart`
- `hive_sync_queue_item.dart`

### Step 2: Implement HiveSyncQueueItem (HiveType 3)

Start with the simplest model — no Freezed mirror, only 6 fields.

```dart
import 'package:hive/hive.dart';

part 'hive_sync_queue_item.g.dart';

@HiveType(typeId: 3)
class HiveSyncQueueItem extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String table;

  @HiveField(2)
  final String operation;

  @HiveField(3)
  final String payload;

  @HiveField(4)
  final DateTime createdAt;

  @HiveField(5)
  int retryCount;

  HiveSyncQueueItem({
    required this.id,
    required this.table,
    required this.operation,
    required this.payload,
    required this.createdAt,
    this.retryCount = 0,
  });
}
```

### Step 3: Implement HiveWallet (HiveType 1)

13 fields mirroring WalletModel. Include `toMap()` and `fromMap()`.

### Step 4: Implement HiveCategory (HiveType 2)

12 fields mirroring CategoryModel. Include `toMap()` and `fromMap()`.

### Step 5: Implement HiveTransaction (HiveType 0)

29 fields mirroring TransactionModel. Largest model — include `toMap()`
and `fromMap()` with all enum and DateTime conversions.

### Step 6: Register adapters in HiveConfig

Update `lib/core/config/hive_config.dart`:

```dart
static Future<void> init() async {
  await Hive.initFlutter();

  Hive.registerAdapter(HiveTransactionAdapter());
  Hive.registerAdapter(HiveWalletAdapter());
  Hive.registerAdapter(HiveCategoryAdapter());
  Hive.registerAdapter(HiveSyncQueueItemAdapter());

  await Hive.openBox(settingsBox);
}
```

### Step 7: Regenerate code

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Step 8: Verify

1. Check that `.g.dart` files are generated for all 4 Hive models
2. Run `flutter analyze` — zero errors
3. Verify adapter class names match HiveConfig registrations

## Key Patterns

### Hive model template (with Freezed mirror)

```dart
import 'package:hive/hive.dart';

part 'hive_model_name.g.dart';

@HiveType(typeId: N)
class HiveModelName extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  // ... all fields with @HiveField annotations

  HiveModelName({
    required this.id,
    required this.userId,
    // ... constructor params
  });

  /// Convert to Map compatible with FreezedModel.fromJson()
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId, // snake_case keys!
      // ... all fields with snake_case keys
      // DateTime → .toIso8601String()
      // Enum strings → as-is
    };
  }

  /// Create from FreezedModel.toJson() output
  factory HiveModelName.fromMap(Map<String, dynamic> map) {
    return HiveModelName(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      // ... all fields from snake_case keys
      // DateTime strings → DateTime.parse()
      // Enum strings → as-is (stored as String)
    );
  }
}
```

### Conversion usage in repositories

```dart
// Freezed → Hive (for local storage)
final hiveModel = HiveTransaction.fromMap(freezedModel.toJson());
await box.put(hiveModel.id, hiveModel);

// Hive → Freezed (for UI consumption)
final hiveModel = box.get(id);
final freezedModel = TransactionModel.fromJson(hiveModel!.toMap());
```

## Validation Checklist

After implementation, every Hive model should pass:

- [ ] All `@HiveField` indices are unique within the model
- [ ] `@HiveType(typeId)` is unique across all Hive models
- [ ] `toMap()` produces snake_case keys matching Freezed `fromJson()`
- [ ] `fromMap()` reads snake_case keys from Freezed `toJson()` output
- [ ] DateTime fields convert correctly (native ↔ ISO 8601 string)
- [ ] Enum fields stored as String, not as int index
- [ ] Nullable fields remain nullable (no null-to-default coercion)
- [ ] Adapter registered in HiveConfig.init() before box opening
- [ ] `.g.dart` file generated successfully by build_runner
- [ ] `flutter analyze` reports no errors for the Hive model files

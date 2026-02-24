# Quickstart: Freezed Data Models

**Branch**: `001-freezed-data-models` | **Date**: 2026-02-23

## Prerequisites

- Flutter SDK ^3.5.0 installed
- Project dependencies installed (`flutter pub get`)
- Familiarity with Freezed + json_serializable patterns

## Implementation Order

### Step 1: Create `build.yaml`

Add `build.yaml` at project root with snake_case JSON key mapping:

```yaml
targets:
  $default:
    builders:
      json_serializable:
        options:
          field_rename: snake
          explicit_to_json: true
```

This maps Dart `camelCase` fields to `snake_case` JSON keys automatically
(e.g., `userId` ↔ `user_id`).

### Step 2: Create new enum + update all 10 enums

**New file**: Create `lib/core/enums/installment_provider.dart` with variants:
`valu`, `aman`, `bank`, `other`, `unknown`.

For each of the 10 enums in `lib/core/enums/`:

1. Add `unknown` as the last variant
2. Update `fromJson()` to use `unknown` as the `orElse` fallback
3. Add `unknown` case to `toArabicLabel()` (return `'غير معروف'` — "unknown")
4. Add `unknown` case to `color` getter (return `AppColors.textMuted`)
5. For `WalletType.mobileWallet`: add `@JsonValue('mobile_wallet')`
6. For `AssetType.realEstate`: add `@JsonValue('real_estate')`

Order doesn't matter — all enums are independent.

### Step 3: Update all 12 models

Update in dependency order (models with no FK dependencies first):

1. **ProfileModel** — no FK deps, minimal changes
2. **NetWorthModel** — no FK deps, view-only DTO
3. **WalletModel** — no FK deps (referenced by others)
4. **CategoryModel** — no FK deps (referenced by others)
5. **AssetModel** — no FK deps
6. **SavingsGoalModel** — no FK deps
7. **SubscriptionModel** — FK to categories
8. **InstallmentModel** — FK to wallets
9. **RecurringTransactionModel** — FK to wallets + categories
10. **ShoppingItemModel** — FK to categories + wallets
11. **ImpulseBuyModel** — no FK deps (but lower priority P3)
12. **TransactionModel** — FK to all of the above (do last)

For each model:
- Replace the field list with exact fields from `data-model.md`
- Keep the `fromJson` and `fromMap` factory pattern
- Ensure correct required/optional and `@Default` annotations
- Ensure correct enum type imports

### Step 4: Regenerate code

```bash
dart run build_runner build --delete-conflicting-outputs
```

This regenerates all `.freezed.dart` and `.g.dart` files with the new
snake_case JSON key mapping and corrected field definitions.

### Step 5: Verify

1. Check that all `.g.dart` files use snake_case keys (e.g., `'user_id'` not `'userId'`)
2. Check that enum maps in `.g.dart` include the `unknown` variant
3. Run `flutter analyze` to ensure no type errors

## Key Patterns

### Model file template

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
// Import enums as needed

part 'model_name.freezed.dart';
part 'model_name.g.dart';

@freezed
class ModelName with _$ModelName {
  const factory ModelName({
    required String id,
    required String userId,
    // ... fields from data-model.md
    @Default(false) bool someFlag,
    DateTime? optionalDate,
  }) = _ModelName;

  factory ModelName.fromJson(Map<String, dynamic> json) =>
      _$ModelNameFromJson(json);

  factory ModelName.fromMap(Map<String, dynamic> map) =>
      ModelName.fromJson(map);
}
```

### Enum file template

```dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum EnumName {
  value1,
  value2,
  unknown; // always last

  String toJson() => name;

  static EnumName fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => EnumName.unknown,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case EnumName.value1: return 'القيمة ١';
      case EnumName.value2: return 'القيمة ٢';
      case EnumName.unknown: return 'غير معروف';
    }
  }

  Color get color {
    switch (this) {
      case EnumName.value1: return AppColors.primary;
      case EnumName.value2: return AppColors.secondary;
      case EnumName.unknown: return AppColors.textMuted;
    }
  }
}
```

## Validation Checklist

After implementation, every model should pass:

- [ ] `fromJson(model.toJson())` round-trip preserves all fields
- [ ] Nullable fields correctly handle `null` values
- [ ] `@Default` values work when fields are omitted from JSON
- [ ] Enum fields deserialize all known variants + `unknown` fallback
- [ ] `.g.dart` files use snake_case JSON keys
- [ ] `fromMap` returns identical result to `fromJson` for same input
- [ ] `flutter analyze` reports no errors

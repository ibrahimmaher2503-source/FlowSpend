# Tasks: Hive Local Models

**Input**: Design documents from `/specs/002-hive-local-models/`
**Prerequisites**: plan.md (required), spec.md (required), research.md, data-model.md, quickstart.md

**Tests**: Not requested in this feature specification — omitted.

**Organization**: Tasks grouped by user story. All 3 user stories are P1 (same priority) so order is driven by dependency: sync queue first (simplest, no Freezed mirror), then entity models (with toMap/fromMap for Freezed conversion), then integration.

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Create the Hive models directory

- [x] T001 Create `lib/data/hive/` directory

**Checkpoint**: Directory exists, ready for model files.

---

## Phase 2: User Story 2 — Queue Offline Changes (Priority: P1)

**Goal**: Provide HiveSyncQueueItem to store offline changes for background sync

**Independent Test**: Create queue items with insert/update/delete operations, store and read back, verify all fields including JSON payload and retryCount.

### Implementation

- [x] T002 [US2] Create HiveSyncQueueItem in `lib/data/hive/hive_sync_queue_item.dart`
  - @HiveType(typeId: 3), extends HiveObject
  - 6 fields: id(String, @HiveField(0)), table(String, @HiveField(1)), operation(String, @HiveField(2)), payload(String, @HiveField(3)), createdAt(DateTime, @HiveField(4)), retryCount(int, @HiveField(5))
  - retryCount defaults to 0 in constructor
  - `part 'hive_sync_queue_item.g.dart';` directive
  - No toMap/fromMap needed — standalone model with no Freezed counterpart

**Checkpoint**: HiveSyncQueueItem model complete. Sync queue structure ready for Phase 4 adapter registration.

---

## Phase 3: User Stories 1 & 3 — Local Storage with Freezed Conversion (Priority: P1) MVP

**Goal**: Provide HiveWallet, HiveCategory, and HiveTransaction models that mirror their Freezed counterparts with lossless toMap()/fromMap() conversion

**Independent Test**: Create a Freezed model, convert via toJson()→fromMap()→Hive store→read→toMap()→fromJson(), verify field-by-field equality.

### Implementation

- [x] T003 [P] [US1/US3] Create HiveWallet in `lib/data/hive/hive_wallet.dart`
  - @HiveType(typeId: 1), extends HiveObject
  - 13 fields per data-model.md: id(@HiveField(0)), userId(1), name(2), nameAr(3, String?), balance(4, double), type(5, String), icon(6, String?), color(7, String?), isHidden(8, bool), isActive(9, bool), sortOrder(10, int), createdAt(11, DateTime?), updatedAt(12, DateTime?)
  - `part 'hive_wallet.g.dart';` directive
  - toMap(): returns Map<String, dynamic> with snake_case keys ('user_id', 'name_ar', 'is_hidden', 'is_active', 'sort_order', 'created_at', 'updated_at'). DateTime?.toIso8601String() for timestamps, enum type as-is (String).
  - fromMap(Map<String, dynamic>): reads snake_case keys, DateTime.parse() for timestamps, nullable fields preserved as null.

- [x] T004 [P] [US1/US3] Create HiveCategory in `lib/data/hive/hive_category.dart`
  - @HiveType(typeId: 2), extends HiveObject
  - 12 fields per data-model.md: id(@HiveField(0)), userId(1), name(2), nameAr(3, String?), icon(4, String?), color(5, String?), type(6, String), monthlyBudget(7, double), isSystem(8, bool), sortOrder(9, int), createdAt(10, DateTime?), updatedAt(11, DateTime?)
  - `part 'hive_category.g.dart';` directive
  - toMap(): snake_case keys ('user_id', 'name_ar', 'monthly_budget', 'is_system', 'sort_order', 'created_at', 'updated_at'). DateTime?.toIso8601String(), type as-is.
  - fromMap(Map<String, dynamic>): reads snake_case keys, DateTime.parse(), nullable fields preserved.

- [x] T005 [P] [US1/US3] Create HiveTransaction in `lib/data/hive/hive_transaction.dart`
  - @HiveType(typeId: 0), extends HiveObject
  - 29 fields per data-model.md: id(@HiveField(0)), userId(1), walletId(2, String?), categoryId(3, String?), toWalletId(4, String?), amount(5, double), type(6, String), description(7, String?), note(8, String?), date(9, DateTime), projectTag(10, String?), isReimbursable(11, bool), reimbursedAt(12, DateTime?), reimbursedBy(13, String?), subscriptionId(14, String?), installmentId(15, String?), recurringId(16, String?), savingsGoalId(17, String?), receiptUrl(18, String?), locationLat(19, double?), locationLng(20, double?), locationName(21, String?), mood(22, String?), source(23, String), rawSms(24, String?), isDeleted(25, bool), deletedAt(26, DateTime?), createdAt(27, DateTime?), updatedAt(28, DateTime?)
  - `part 'hive_transaction.g.dart';` directive
  - toMap(): snake_case keys for all 29 fields ('user_id', 'wallet_id', 'category_id', 'to_wallet_id', 'project_tag', 'is_reimbursable', 'reimbursed_at', 'reimbursed_by', 'subscription_id', 'installment_id', 'recurring_id', 'savings_goal_id', 'receipt_url', 'location_lat', 'location_lng', 'location_name', 'raw_sms', 'is_deleted', 'deleted_at', 'created_at', 'updated_at'). DateTime?.toIso8601String() for all 5 date fields, enum strings as-is.
  - fromMap(Map<String, dynamic>): reads snake_case keys, DateTime.parse() for date fields, nullable fields preserved.

**Checkpoint**: All 3 entity models + sync queue model complete. toMap()/fromMap() conversion ready. Proceed to adapter registration.

---

## Phase 4: Integration — Adapter Registration

**Purpose**: Wire all 4 Hive adapters into HiveConfig so boxes can be opened

- [x] T006 Register all 4 adapters in `lib/core/config/hive_config.dart`
  - Add imports for all 4 Hive models
  - Replace placeholder comments with actual adapter registrations:
    - `Hive.registerAdapter(HiveTransactionAdapter());`
    - `Hive.registerAdapter(HiveWalletAdapter());`
    - `Hive.registerAdapter(HiveCategoryAdapter());`
    - `Hive.registerAdapter(HiveSyncQueueItemAdapter());`
  - Adapters MUST be registered before `Hive.openBox(settingsBox)` call

**Checkpoint**: All adapters registered. Ready for code generation.

---

## Phase 5: Code Generation & Verification

**Purpose**: Generate TypeAdapter code and verify everything compiles

- [x] T007 Run `dart run build_runner build --delete-conflicting-outputs` to generate `.g.dart` files for all 4 Hive models

- [x] T008 Verify implementation
  - Confirm 4 `.g.dart` files exist: `hive_transaction.g.dart`, `hive_wallet.g.dart`, `hive_category.g.dart`, `hive_sync_queue_item.g.dart`
  - Run `flutter analyze` — zero errors for Hive model files
  - Spot-check: adapter class names in `.g.dart` match HiveConfig registrations (HiveTransactionAdapter, HiveWalletAdapter, HiveCategoryAdapter, HiveSyncQueueItemAdapter)
  - Spot-check: HiveField indices are unique within each model (no duplicates)
  - Spot-check: toMap() keys are snake_case and match Freezed model's fromJson() expectations

**Checkpoint**: All code generated, no analysis errors, adapters verified. Feature complete.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Phase 1 (Setup)**: No dependencies — start immediately
- **Phase 2 (US2 — Sync Queue)**: Depends on Phase 1 (directory must exist)
- **Phase 3 (US1/US3 — Entity Models)**: Depends on Phase 1 (directory must exist). Independent of Phase 2.
- **Phase 4 (Integration)**: Depends on Phases 2 + 3 (all 4 models must exist for imports)
- **Phase 5 (Verification)**: Depends on Phase 4 (adapters must be registered for clean analyze)

### Parallel Opportunities

```
Phase 1: T001 (sequential — must complete first)
          │
          ├─── Phase 2: T002 [US2] ──────────────────┐
          │                                           │
          └─── Phase 3: T003 [P] ─┐                  │
                        T004 [P] ─┤ (all parallel)   │
                        T005 [P] ─┘                  │
                                   │                  │
                                   └──── Phase 4: T006 (waits for T002-T005)
                                                  │
                                                  └── Phase 5: T007 → T008
```

### Task Count

| Phase | Tasks | Parallel |
|-------|-------|----------|
| Setup | 1 | — |
| US2 — Sync Queue | 1 | — |
| US1/US3 — Entity Models | 3 | All 3 parallel |
| Integration | 1 | — |
| Verification | 2 | Sequential |
| **Total** | **8** | **4 parallelizable** |

---

## Implementation Strategy

### Recommended Order (Solo Developer)

1. T001 — Create directory
2. T002 — HiveSyncQueueItem (warmup — simplest model, 6 fields)
3. T003 — HiveWallet (13 fields, medium complexity)
4. T004 — HiveCategory (12 fields, similar to Wallet)
5. T005 — HiveTransaction (29 fields, largest — do last)
6. T006 — Register adapters in HiveConfig
7. T007 — Run build_runner
8. T008 — Verify everything

### Notes

- [P] tasks = different files, no dependencies between them
- [US1/US3] combined because toMap()/fromMap() is integral to each model file
- Commit after each model (T002-T005) for clean git history
- T007 must run after ALL models are written (build_runner processes all at once)
- T008 is the final validation gate — do not skip any check

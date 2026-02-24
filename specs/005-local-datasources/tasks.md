# Tasks: Local Datasources

**Input**: Design documents from `/specs/005-local-datasources/`
**Prerequisites**: plan.md (required), spec.md (required), research.md, data-model.md, quickstart.md

**Tests**: Not requested in this feature specification — omitted.

**Organization**: Tasks are grouped by user story. All datasource files are independent (different files, no cross-dependencies) and can run in parallel after Phase 1.

## Phase 1: Setup (Priority: P0)

**Purpose**: Create directory structure for local datasources

- [x] T001 Create directory `lib/data/datasources/local/`

**Checkpoint**: Directory exists and is ready for datasource files.

---

## Phase 2: User Story 1 — Transaction Local Storage (Priority: P1)

**Goal**: Provide local CRUD and date-range filtering for cached transactions

**Independent Test**: Import TransactionLocalDs, verify all 5 methods exist with correct signatures. Run `flutter analyze` on the file — zero errors.

### Implementation

- [x] T002 [P] [US1] Create `TransactionLocalDs` in `lib/data/datasources/local/transaction_local_ds.dart`
  - Private `_openBox()` helper: returns `Box<HiveTransaction>` via lazy open using `HiveConfig.transactionsBox`
  - Methods: getAll() returns box.values.toList(), insert(HiveTransaction) via box.put(id, obj), update(HiveTransaction) via box.put(id, obj), delete(id) via box.delete(id), getByDateRange(from, to) filters box.values where date >= from && date <= to (inclusive)
  - Import: `hive_flutter`, `../../hive/hive_transaction.dart`, `../../../core/config/hive_config.dart`

**Checkpoint**: TransactionLocalDs created with 5 methods + lazy box helper.

---

## Phase 3: User Story 2 — Wallet Local Storage (Priority: P1)

**Goal**: Provide local CRUD for cached wallets

**Independent Test**: Import WalletLocalDs, verify all 5 methods exist with correct signatures. Run `flutter analyze` on the file — zero errors.

### Implementation

- [x] T003 [P] [US2] Create `WalletLocalDs` in `lib/data/datasources/local/wallet_local_ds.dart`
  - Private `_openBox()` helper: returns `Box<HiveWallet>` via lazy open using `HiveConfig.walletsBox`
  - Methods: getAll() returns box.values.toList(), getById(id) returns box.get(id) as HiveWallet? (nullable), insert(HiveWallet) via box.put(id, obj), update(HiveWallet) via box.put(id, obj), delete(id) via box.delete(id)
  - Import: `hive_flutter`, `../../hive/hive_wallet.dart`, `../../../core/config/hive_config.dart`

**Checkpoint**: WalletLocalDs created with 5 methods + lazy box helper.

---

## Phase 4: User Story 3 — Sync Queue Management (Priority: P1)

**Goal**: Provide queue management for offline change tracking

**Independent Test**: Import SyncQueueDs, verify all 5 methods exist with correct signatures. Run `flutter analyze` on the file — zero errors.

### Implementation

- [x] T004 [P] [US3] Create `SyncQueueDs` in `lib/data/datasources/local/sync_queue_ds.dart`
  - Private `_openBox()` helper: returns `Box<HiveSyncQueueItem>` via lazy open using `HiveConfig.syncQueueBox`
  - Methods: addToQueue(HiveSyncQueueItem) via box.put(id, item), getAll() returns box.values.toList(), remove(id) via box.delete(id), clear() via box.clear(), getPending() filters box.values where retryCount < 3 then sorts by createdAt ascending
  - Import: `hive_flutter`, `../../hive/hive_sync_queue_item.dart`, `../../../core/config/hive_config.dart`

**Checkpoint**: SyncQueueDs created with 5 methods + lazy box helper.

---

## Phase 5: Verification

**Purpose**: Confirm all 3 datasources compile and meet cross-cutting requirements

- [x] T005 Verify all local datasources
  - Run `flutter analyze lib/data/datasources/local/` — zero errors
  - Confirm all 3 files exist in `lib/data/datasources/local/`
  - Confirm every class has `_openBox()` helper using `HiveConfig` constants
  - Confirm no hardcoded box name strings
  - Confirm TransactionLocalDs.getByDateRange() uses inclusive bounds
  - Confirm SyncQueueDs.getPending() filters retryCount < 3 and sorts by createdAt ascending
  - Confirm WalletLocalDs.getById() returns nullable HiveWallet?
  - Confirm no `print()` statements
  - Confirm no Riverpod imports
  - Confirm no Flutter framework imports (only hive_flutter)

**Checkpoint**: Zero analysis errors, all cross-cutting requirements met. Feature complete.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Phase 1 (Setup)**: No dependencies — can start immediately
- **Phase 2 (US1)**: Depends on Phase 1 (directory exists)
- **Phase 3 (US2)**: Depends on Phase 1 only — can run in parallel with Phase 2
- **Phase 4 (US3)**: Depends on Phase 1 only — can run in parallel with Phases 2-3
- **Phase 5 (Verification)**: Depends on all implementation phases (2-4)

### User Story Dependencies

- **US1 (P1)**: No dependencies on other stories
- **US2 (P1)**: No dependencies on other stories
- **US3 (P1)**: No dependencies on other stories
- All 3 stories can run in parallel after Phase 1

### Task Count

| Phase | Tasks | Parallel |
|-------|-------|----------|
| Setup | 1 | — |
| US1 (Transaction) | 1 | 1 |
| US2 (Wallet) | 1 | 1 |
| US3 (Sync Queue) | 1 | 1 |
| Verification | 1 | — |
| **Total** | **5** | **3** |

---

## Parallel Example: All User Stories

```bash
# After T001 (directory created), ALL 3 datasource tasks can run in parallel:

Task T002: "TransactionLocalDs in transaction_local_ds.dart"
Task T003: "WalletLocalDs in wallet_local_ds.dart"
Task T004: "SyncQueueDs in sync_queue_ds.dart"
```

---

## Implementation Strategy

### MVP First (US1 Only)

1. Complete Phase 1: Setup (T001)
2. Complete Phase 2: US1 — TransactionLocalDs (T002)
3. **STOP and VALIDATE**: `flutter analyze` on the file
4. Transaction repository can now use local cache

### Full Delivery

1. T001 → create directory
2. T002-T004 → all 3 datasources in parallel
3. T005 → verify all

---

## Notes

- All 3 datasource files are independent — no file imports another datasource
- Each class follows the same lazy box opening pattern from research.md R-001
- Box keys use the entity's `id` field (String UUID) per research.md R-002
- `insert` and `update` both call `box.put(id, obj)` — Hive put is an upsert
- `getByDateRange` filters in-memory per research.md R-003
- `getPending` uses `retryCount < 3` threshold per constitution "max 3 retries"
- Datasources accept/return Hive models only — no Freezed model conversion here

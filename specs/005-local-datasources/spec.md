# Feature Specification: Local Datasources

**Feature Branch**: `005-local-datasources`
**Created**: 2026-02-23
**Status**: Draft
**Input**: User description: "Local datasources — transaction_local_ds (getAll, insert, update, delete, getByDateRange), wallet_local_ds (get/insert/update/delete), sync_queue_ds (addToQueue, getAll, remove, clear, getPending). All in lib/data/datasources/local/"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Read and write transactions locally for instant UI feedback (Priority: P1)

A user records a new expense and it appears in the transaction list immediately without waiting for a network response. The repository layer writes a HiveTransaction to local storage, and the UI reads from the same Hive box. Users can also filter cached transactions by date range for month-based views.

**Why this priority**: Transactions are the core data entity in FlowSpend. The dashboard, transaction list, analytics, and budgets screens all read from the local transaction cache. Without a transaction local datasource, the app cannot display financial data offline.

**Independent Test**: Open the transactions Hive box, insert a HiveTransaction, call getAll() and verify the item is returned. Call getByDateRange() with a matching range and verify the item is included. Call delete() and verify getAll() no longer returns the item.

**Acceptance Scenarios**:

1. **Given** an empty transactions box, **When** insert() is called with a HiveTransaction, **Then** getAll() returns a list containing that transaction.
2. **Given** 5 transactions with dates spanning January and February, **When** getByDateRange(feb1, feb28) is called, **Then** only February transactions are returned.
3. **Given** a transaction in the box, **When** update() is called with the same id but a different amount, **Then** getAll() returns the transaction with the updated amount.
4. **Given** a transaction in the box, **When** delete(id) is called, **Then** getAll() no longer includes that transaction.

---

### User Story 2 - Read and write wallets locally for instant balance display (Priority: P1)

A user opens the app and immediately sees their wallet balances loaded from Hive. When a wallet is added or updated, the local datasource persists the change so it survives app restarts and displays instantly on the next launch.

**Why this priority**: Wallet balances appear on the home dashboard and are required for the add-transaction flow (wallet picker). Without a wallet local datasource, wallet data requires a network fetch every time the app opens.

**Independent Test**: Open the wallets Hive box, insert a HiveWallet, call getAll() and verify the wallet is returned with correct balance and type.

**Acceptance Scenarios**:

1. **Given** an empty wallets box, **When** insert() is called with a HiveWallet, **Then** getAll() returns the wallet with all fields intact.
2. **Given** a wallet in the box, **When** update() is called with a new balance, **Then** getById() returns the wallet with the updated balance.
3. **Given** a wallet in the box, **When** delete(id) is called, **Then** getAll() no longer includes that wallet.

---

### User Story 3 - Queue offline changes for reliable background sync (Priority: P1)

A user makes changes while offline (insert a transaction, update a wallet). Each change is enqueued as a HiveSyncQueueItem. When the sync service runs, it calls getPending() to get items with retryCount < 3, processes them, and removes successful items from the queue. The queue can also be cleared after a full sync.

**Why this priority**: The sync queue is the bridge between offline writes and the Supabase backend. Without it, changes made offline are lost. This is a non-negotiable requirement of Constitution Principle I (Offline-First Architecture).

**Independent Test**: Add 3 queue items, verify getAll() returns 3 items. Call remove(id) on one, verify getAll() returns 2. Call clear(), verify getAll() returns empty list.

**Acceptance Scenarios**:

1. **Given** an empty sync queue box, **When** addToQueue() is called with a HiveSyncQueueItem, **Then** getAll() returns a list containing that item.
2. **Given** 3 items in the queue (retryCount: 0, 2, 4), **When** getPending() is called, **Then** only items with retryCount < 3 are returned (2 items).
3. **Given** an item in the queue, **When** remove(id) is called, **Then** getAll() no longer includes that item.
4. **Given** multiple items in the queue, **When** clear() is called, **Then** getAll() returns an empty list.

---

### Edge Cases

- What happens when the Hive box has not been opened yet when a datasource method is called? The datasource opens the box lazily before performing the operation.
- What happens when getByDateRange() receives a `from` date that is after the `to` date? Returns an empty list (no dates can fall within an inverted range).
- What happens when delete() is called with a non-existent id? The operation completes silently (Hive delete on a missing key is a no-op).
- What happens when update() is called with an id that does not exist in the box? The item is written at that key, effectively becoming an insert (Hive put is an upsert).
- What happens when the sync queue contains items with malformed JSON payloads? The local datasource stores payloads as opaque strings — validation is the sync service's responsibility.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST provide a `TransactionLocalDs` class that reads and writes `HiveTransaction` objects to the `transactions` Hive box.
- **FR-002**: `TransactionLocalDs` MUST provide `getAll()` returning all HiveTransaction objects from the box.
- **FR-003**: `TransactionLocalDs` MUST provide `insert(HiveTransaction)` that stores the transaction using its `id` as the box key.
- **FR-004**: `TransactionLocalDs` MUST provide `update(HiveTransaction)` that overwrites the existing entry at the same `id` key.
- **FR-005**: `TransactionLocalDs` MUST provide `delete(String id)` that removes the entry from the box by key.
- **FR-006**: `TransactionLocalDs` MUST provide `getByDateRange(DateTime from, DateTime to)` that filters cached transactions by their `date` field, returning only those within the inclusive range.
- **FR-007**: System MUST provide a `WalletLocalDs` class that reads and writes `HiveWallet` objects to the `wallets` Hive box.
- **FR-008**: `WalletLocalDs` MUST provide `getAll()`, `getById(String id)`, `insert(HiveWallet)`, `update(HiveWallet)`, and `delete(String id)` methods.
- **FR-009**: System MUST provide a `SyncQueueDs` class that manages `HiveSyncQueueItem` objects in the `syncQueue` Hive box.
- **FR-010**: `SyncQueueDs` MUST provide `addToQueue(HiveSyncQueueItem)` that stores the item using its `id` as the box key.
- **FR-011**: `SyncQueueDs` MUST provide `getAll()` returning all queue items.
- **FR-012**: `SyncQueueDs` MUST provide `remove(String id)` that deletes a single queue item by key.
- **FR-013**: `SyncQueueDs` MUST provide `clear()` that removes all items from the queue box.
- **FR-014**: `SyncQueueDs` MUST provide `getPending()` that returns only queue items with `retryCount < 3`, ordered by `createdAt` ascending (oldest first).
- **FR-015**: All local datasource classes MUST open their respective Hive box lazily (open if not already open) before performing operations, using box names from `HiveConfig` constants.
- **FR-016**: All local datasource classes MUST be pure Dart classes with no Riverpod or Flutter framework dependencies in the datasource layer.

### Key Entities

- **TransactionLocalDs**: Wraps Hive box operations for HiveTransaction (box: `transactions`). Provides standard CRUD plus date-range filtering. Used by `TransactionRepositoryImpl` for the local read/write leg of the offline-first pattern.
- **WalletLocalDs**: Wraps Hive box operations for HiveWallet (box: `wallets`). Provides standard CRUD. Used by `WalletRepositoryImpl` for local wallet cache.
- **SyncQueueDs**: Wraps Hive box operations for HiveSyncQueueItem (box: `syncQueue`). Provides queue management (add, remove, clear, getPending). Used by `SyncService` to drain offline changes to Supabase.

## Assumptions

- Box names are defined in `HiveConfig` constants: `transactionsBox`, `walletsBox`, `syncQueueBox`.
- Hive boxes are opened lazily by each datasource when first accessed (not eagerly at app startup, except the settings box).
- All data is stored using the Hive object's `id` field as the box key, enabling O(1) lookups by id.
- `getPending()` uses the threshold `retryCount < 3` matching the constitution's "max 3 retries per item" rule.
- Category local datasource is not included in this task scope — it may be added in a future task.
- These datasources do not perform any Freezed-to-Hive conversion; the repository layer handles model conversion before calling local datasource methods.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All 3 local datasource files compile without errors — `flutter analyze` reports zero issues on `lib/data/datasources/local/`.
- **SC-002**: TransactionLocalDs supports CRUD and date-range filtering with correct Hive box operations.
- **SC-003**: SyncQueueDs.getPending() correctly filters items by retry count threshold, returning only retryable items in creation order.
- **SC-004**: All datasource classes use HiveConfig box name constants — no hardcoded box name strings.
- **SC-005**: No Riverpod, no Flutter framework imports, and no `print()` statements in any local datasource file.

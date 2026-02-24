# Feature Specification: Hive Local Models

**Feature Branch**: `002-hive-local-models`
**Created**: 2026-02-23
**Status**: Draft
**Input**: User description: "Hive local models — HiveTransaction mirrors TransactionModel HiveType(0), HiveWallet mirrors WalletModel HiveType(1), HiveCategory mirrors CategoryModel HiveType(2), HiveSyncQueueItem HiveType(3) with sync queue fields. Register all adapters in HiveConfig."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Store and retrieve financial data locally for instant access (Priority: P1)

A user opens the app and immediately sees their transactions, wallets, and
categories loaded from local Hive storage — without waiting for a network
request. When the user records a new transaction or modifies a wallet, the
change is persisted locally first so the UI updates instantly.

**Why this priority**: Offline-first is the foundation of the app architecture.
Every screen depends on reading cached data from Hive. Without local models,
the app cannot display data without a network connection.

**Independent Test**: Store a transaction, wallet, and category to their
respective Hive boxes, close and reopen the boxes, and verify all fields are
read back with full fidelity.

**Acceptance Scenarios**:

1. **Given** a HiveTransaction stored in the transactions box, **When** the
   box is closed and reopened, **Then** all fields match the original values
   including enums, dates, and nullable fields.
2. **Given** a HiveWallet stored with balance=5000 and type=cash, **When**
   read back from the box, **Then** balance and type are preserved exactly.
3. **Given** a HiveCategory with an Arabic name and monthlyBudget=2000,
   **When** read back, **Then** the Arabic text and numeric value are intact.
4. **Given** a Hive model created from a Freezed model via `toJson()`/
   `fromMap()`, **When** converted back via `toMap()`/`fromJson()`, **Then**
   the Freezed model is identical to the original.

---

### User Story 2 - Queue offline changes for background sync (Priority: P1)

A user makes changes while offline (inserts, updates, deletes). Each change
is recorded as a sync queue item in Hive. When connectivity is restored, the
background sync service drains the queue and pushes changes to Supabase.

**Why this priority**: The sync queue is the bridge between offline-first
local writes and the remote Supabase backend. Without it, offline changes
are lost when the app restarts.

**Independent Test**: Create multiple sync queue items with different
operations (insert, update, delete), store them, read them back in creation
order, and verify all fields including the JSON payload.

**Acceptance Scenarios**:

1. **Given** a HiveSyncQueueItem with operation="insert" and a JSON payload,
   **When** stored and read back, **Then** the operation, table name, and
   full payload string are preserved.
2. **Given** three queue items created in sequence, **When** read from the
   box, **Then** they are retrievable in creation order via their IDs.
3. **Given** a queue item with retryCount=3, **When** read back, **Then**
   retryCount is exactly 3 (not reset or lost).

---

### User Story 3 - Convert between Hive and Freezed models seamlessly (Priority: P1)

The repository layer converts Freezed models (used by the UI and business
logic) to Hive models (used for local persistence) and back. This conversion
must be lossless — every field on the Freezed model must survive the
round-trip through Hive storage.

**Why this priority**: The repository pattern depends on transparent
conversion between Freezed and Hive models. If any field is lost during
conversion, data integrity breaks.

**Independent Test**: Create a Freezed TransactionModel with all 29 fields
populated, convert to HiveTransaction via `toJson()`/`fromMap()`, store in
Hive, read back, convert to Freezed model, and verify field-by-field equality.

**Acceptance Scenarios**:

1. **Given** a TransactionModel with all fields set, **When** converted to
   HiveTransaction and back, **Then** every field matches the original.
2. **Given** a WalletModel with WalletType.mobileWallet, **When** converted
   through Hive, **Then** the enum variant is preserved (not lost to string
   conversion).
3. **Given** a TransactionModel with null optional fields, **When** converted
   through Hive, **Then** null fields remain null (not replaced with defaults).

---

### Edge Cases

- What happens when a Hive box is corrupted or unreadable on app startup?
- How does the system handle enum values stored in Hive that no longer exist
  in the current app version (e.g., after a schema migration)?
- What happens when a sync queue item's payload contains very large JSON
  (e.g., a transaction with a long rawSms or receiptUrl)?
- How does the system handle DateTime timezone differences between what was
  stored in Hive and what the app expects?
- What happens when the app is force-killed mid-write to a Hive box?

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST provide a HiveTransaction model that mirrors every
  field of TransactionModel (29 fields) with compatible types for Hive
  storage, registered as HiveType(0).
- **FR-002**: System MUST provide a HiveWallet model that mirrors every field
  of WalletModel (13 fields) with compatible types for Hive storage,
  registered as HiveType(1).
- **FR-003**: System MUST provide a HiveCategory model that mirrors every
  field of CategoryModel (12 fields) with compatible types for Hive storage,
  registered as HiveType(2).
- **FR-004**: System MUST provide a HiveSyncQueueItem model registered as
  HiveType(3) with fields: id (String), table (String), operation (String:
  insert/update/delete), payload (String: JSON-encoded), createdAt
  (DateTime), retryCount (int).
- **FR-005**: Each Hive model MUST provide a `toMap()` method that produces
  a `Map<String, dynamic>` compatible with the corresponding Freezed model's
  `fromJson()` factory.
- **FR-006**: Each Hive model MUST provide a `fromMap()` factory that accepts
  the output of the corresponding Freezed model's `toJson()` method.
- **FR-007**: All Hive type adapters MUST be registered in HiveConfig.init()
  before any box is opened.
- **FR-008**: Enum fields in Hive models MUST be stored as String type,
  preserving the value produced by Freezed's `toJson()` serialization.
  Reconstruction via Freezed `fromJson()` MUST handle the `unknown` fallback
  for unrecognized values.
- **FR-009**: DateTime fields in Hive models MUST be stored as native DateTime
  objects. The `toMap()`/`fromMap()` conversion methods MUST use ISO 8601
  strings for Freezed interop, matching the Supabase/JSON serialization format.
- **FR-010**: Nullable fields on Freezed models MUST remain nullable on the
  corresponding Hive model — no null-to-default coercion.

### Key Entities

- **HiveTransaction**: Local cache of financial transactions. Mirrors all 29
  fields of TransactionModel including 6 FK string references, enum fields
  (type, source, mood), location coordinates, soft-delete fields, and
  timestamps. HiveType(0).
- **HiveWallet**: Local cache of user wallets. Mirrors all 13 fields of
  WalletModel including balance, wallet type enum, visibility flags, and
  Arabic name. HiveType(1).
- **HiveCategory**: Local cache of transaction categories. Mirrors all 12
  fields of CategoryModel including category type enum, monthly budget, and
  system flag. HiveType(2).
- **HiveSyncQueueItem**: Offline change queue entry. Contains table name,
  CRUD operation, JSON-encoded payload of the changed entity, creation
  timestamp, and retry counter. HiveType(3).

## Assumptions

- Hive models use `@HiveType` and `@HiveField` annotations with
  `hive_generator` for code generation.
- Enum fields are stored as String in Hive (not as int indices) to survive
  enum reordering across app versions.
- DateTime fields are stored as DateTime objects natively in Hive (Hive
  supports DateTime natively), but the `toMap()`/`fromMap()` conversion
  uses ISO 8601 strings for Freezed compatibility.
- HiveField indices are stable and will not be reordered in future versions
  to maintain backward compatibility with existing local data.
- The sync queue payload stores the full entity JSON (not a diff), enabling
  simple insert/update operations on the remote backend.
- Box names are already defined in HiveConfig (transactionsBox, walletsBox,
  categoriesBox, syncQueueBox).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All 4 Hive models store and retrieve data with 100% field
  fidelity — no data loss on write-read round-trip.
- **SC-002**: Freezed-to-Hive-to-Freezed conversion produces identical
  models for all 3 mirrored entities (Transaction, Wallet, Category).
- **SC-003**: All 4 Hive type adapters are registered and functional — boxes
  can be opened and used without runtime TypeAdapter errors.
- **SC-004**: Sync queue items preserve their JSON payload string and
  retry count across storage cycles.
- **SC-005**: The generated code compiles without errors (`flutter analyze`
  passes with zero errors related to Hive models).
- **SC-006**: Enum fields survive Hive storage including the `unknown`
  fallback — no crashes when reading data with unrecognized enum strings.

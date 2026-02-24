# Research: Local Datasources

**Feature**: 005-local-datasources
**Date**: 2026-02-23

## R-001: Lazy Box Opening Pattern

**Decision**: Each datasource uses a private `_openBox()` helper that checks `Hive.isBoxOpen(name)` before calling `Hive.openBox<T>(name)`. If already open, returns the existing box reference.

**Rationale**: Hive boxes may not be opened at app startup (HiveConfig.init() only opens the settings box). Datasources must be resilient to being called at any point in the app lifecycle. The lazy pattern avoids double-open errors and is idempotent.

**Alternatives considered**:
- **Eager opening in constructor**: Rejected — constructor would need to be async, complicating instantiation in Riverpod providers.
- **Require caller to open box first**: Rejected — pushes infrastructure concern to the repository layer, violating separation of responsibilities.
- **Open all boxes in HiveConfig.init()**: Rejected — delays app startup and opens boxes that may never be used in a session.

---

## R-002: Box Key Strategy

**Decision**: Use the object's `id` field (String UUID) as the Hive box key for all entities.

**Rationale**: Enables O(1) lookups by id (`box.get(id)`), O(1) updates (`box.put(id, obj)`), and O(1) deletes (`box.delete(id)`). This matches the remote datasource pattern where every entity has a UUID primary key.

**Alternatives considered**:
- **Auto-increment integer keys**: Rejected — requires maintaining a separate counter and doesn't enable direct id-based lookup without iterating.
- **No explicit key (auto-key)**: Rejected — Hive auto-keys are integers, making it impossible to find an entity by its UUID without scanning all values.

---

## R-003: getByDateRange Implementation

**Decision**: Filter in-memory by iterating `box.values` and comparing `transaction.date` against the `from`/`to` bounds (inclusive on both ends).

**Rationale**: Hive has no query engine — all filtering must be done in Dart. For typical user data volumes (hundreds to low thousands of transactions), in-memory filtering is well within 16ms frame budget. The `date` field is a native `DateTime` on `HiveTransaction`, enabling direct comparison without parsing.

**Alternatives considered**:
- **Secondary Hive box indexed by date**: Rejected — adds complexity (two boxes to keep in sync) for negligible performance gain at expected data volumes.
- **Store date as int (millisSinceEpoch) for faster comparison**: Rejected — `DateTime` comparison is already fast, and this would break the `toMap()` / `fromMap()` contract with Freezed models.

---

## R-004: getPending() Filter and Sort

**Decision**: Filter `box.values` where `retryCount < 3`, then sort by `createdAt` ascending (oldest first).

**Rationale**: The constitution mandates "max 3 retries per item" for the sync queue. Items with `retryCount >= 3` have exhausted their retries and should not be re-attempted. Processing oldest-first (FIFO) preserves the chronological order of user actions, which matters for operations that depend on sequence (e.g., insert before update).

**Alternatives considered**:
- **Filter at the SyncService level instead of datasource**: Rejected — the datasource should provide a clean `getPending()` API so the sync service doesn't need to know the retry threshold implementation detail.
- **Use a separate box for pending vs failed items**: Rejected — over-engineering for a simple filter. One box with a status-based query is simpler.

---

## R-005: No Shared Base Class

**Decision**: Each datasource is a standalone class. No `BaseLocalDs<T>` generic.

**Rationale**: Constitution Principle VII (Simplicity) favors the simplest solution. The 3 datasources have different method signatures (TransactionLocalDs has `getByDateRange`, SyncQueueDs has `getPending`/`clear`/`addToQueue`). A base class would either be so generic it adds no value, or would require overrides for every specialized method.

**Alternatives considered**:
- **Abstract `BaseLocalDs<T>` with CRUD methods**: Rejected — only `getAll`, `delete` would be truly shared. Insert/update differ (wallet has `getById`, sync queue has `addToQueue`). 2 shared methods don't justify a class hierarchy.

---

## R-006: SyncQueueDs.clear() Behavior

**Decision**: `clear()` calls `box.clear()` which removes all entries from the box. This is a full wipe, not a selective delete.

**Rationale**: `clear()` is intended for use after a successful full sync — when all pending items have been pushed to Supabase, the entire queue can be emptied in one operation. This is simpler and faster than iterating and removing individual items.

**Alternatives considered**:
- **Remove only items with retryCount < 3**: Rejected — that would be `clearPending()`, a different semantic. `clear()` means "empty the entire queue" which is the expected behavior after a full database sync.

---

## R-007: WalletLocalDs.getById() Return Type

**Decision**: `getById(String id)` returns `HiveWallet?` (nullable), not `HiveWallet`.

**Rationale**: Hive `box.get(key)` returns `null` if the key doesn't exist. Returning nullable aligns with Hive's behavior and avoids throwing on cache miss. The repository layer can handle null by falling back to a remote fetch.

**Alternatives considered**:
- **Throw on null**: Rejected — a cache miss is not an error condition. Throwing would force try/catch in the repository for normal flow control.
- **Return a default/empty wallet**: Rejected — fabricating data is worse than returning null.

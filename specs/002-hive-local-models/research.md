# Research: Hive Local Models

**Branch**: `002-hive-local-models` | **Date**: 2026-02-23

## R-001: Hive Type Registration Strategy

**Decision**: Use `@HiveType(typeId: N)` annotation with `hive_generator` for
automatic adapter generation. Assign fixed type IDs: HiveTransaction=0,
HiveWallet=1, HiveCategory=2, HiveSyncQueueItem=3.

**Rationale**: `hive_generator` automatically creates TypeAdapter classes from
annotated models, eliminating manual serialization code. Fixed type IDs ensure
backward compatibility — once assigned, they must never change.

**Alternatives considered**:
- Manual TypeAdapter implementation — rejected: verbose, error-prone for 50+ fields,
  violates Constitution Principle VII (Simplicity).
- Storing raw JSON strings in Hive — rejected: loses type safety and Hive's
  efficient binary storage; every read would require JSON parsing.

---

## R-002: Enum Storage Strategy

**Decision**: Store enum fields as `String` in Hive models using each enum's
`name` property. Reconstruct using the enum's `fromJson()` method which
includes `unknown` fallback.

**Rationale**: Storing enums as strings (not int indices) is resilient to
enum reordering across app versions. If a new variant is inserted in the
middle of an enum, string-based storage still maps correctly. The `unknown`
fallback (from feature 001) ensures unrecognized strings don't crash.

**Alternatives considered**:
- Store as int index — rejected: breaks if enum order changes between versions.
- Store as HiveType sub-adapters — rejected: overkill for simple string enums,
  adds unnecessary type IDs.

---

## R-003: DateTime Storage Strategy

**Decision**: Store DateTime fields as native `DateTime` objects in Hive.
Use ISO 8601 string conversion only in `toMap()`/`fromMap()` for Freezed
interop.

**Rationale**: Hive natively supports DateTime serialization (stored as
microseconds since epoch). This is more efficient than string storage and
avoids parsing overhead on every read. The `toMap()`/`fromMap()` methods
handle ISO 8601 conversion only when bridging to/from Freezed models.

**Alternatives considered**:
- Store as ISO 8601 strings — rejected: wastes storage, adds parsing on every
  read, and Hive handles DateTime natively.
- Store as milliseconds int — rejected: loses sub-millisecond precision and
  timezone info that Hive's native DateTime preserves.

---

## R-004: Field Mapping Strategy (Hive ↔ Freezed)

**Decision**: Each Hive model provides `toMap()` and `fromMap()` methods that
produce/consume `Map<String, dynamic>` using **snake_case keys** — matching
the Freezed model's `toJson()`/`fromJson()` format (configured via
`build.yaml` `field_rename: snake`).

**Rationale**: The Freezed models use snake_case JSON keys (via build.yaml).
The Hive `toMap()` output must use the same key format so that
`FreezedModel.fromJson(hiveModel.toMap())` works directly. This avoids
a separate camelCase↔snake_case conversion layer.

**Alternatives considered**:
- Use camelCase keys in Hive toMap — rejected: would require a separate
  mapping layer since Freezed expects snake_case.
- Share the generated `_$FromJson` functions — rejected: Freezed generated
  code is private and not designed for external consumption.

---

## R-005: HiveField Index Assignment

**Decision**: Assign sequential `@HiveField(N)` indices starting from 0 for
each model, matching the field order in the Freezed model. Reserve gaps
(skip indices) for future fields is NOT needed — Hive handles missing fields
gracefully by returning null.

**Rationale**: Hive's binary format uses field indices for storage. Fields
can be added at any new index in future versions without breaking existing
data. Removed fields simply return null when read from old data. No need
to pre-allocate gaps.

**Key rule**: Once a HiveField index is assigned, it MUST NEVER be reused
for a different field. Deleted fields leave their index permanently reserved.

---

## R-006: Sync Queue Design

**Decision**: HiveSyncQueueItem stores the full entity JSON as a single
String field (not as a nested Hive object). Fields: id, table, operation,
payload (JSON string), createdAt, retryCount.

**Rationale**: Storing the full JSON string keeps the sync queue model
simple and decoupled from entity schemas. The SyncService can deserialize
the payload only when needed (at sync time), not on every queue read.
This also means the queue doesn't need to know about entity-specific
TypeAdapters.

**Alternatives considered**:
- Store payload as Map<String, dynamic> — rejected: Hive doesn't natively
  support arbitrary Map values with mixed types efficiently.
- Store payload as a typed Hive object — rejected: would couple the queue
  to every entity model, adding complexity.

---

## R-007: Existing Codebase Integration

**Decision**: Create all Hive models in `lib/data/hive/` directory, update
`HiveConfig.init()` to register adapters, and add `part` directives for
generated `.g.dart` files.

**Findings from codebase analysis**:
- `lib/data/hive/` directory does not exist yet — needs creation.
- `HiveConfig` at `lib/core/config/hive_config.dart` already has:
  - Box name constants: transactionsBox, walletsBox, categoriesBox, syncQueueBox, settingsBox.
  - Placeholder comments for adapter registration.
  - `init()` method that calls `Hive.initFlutter()` and opens settingsBox.
- `pubspec.yaml` has: hive ^2.2.3, hive_flutter ^1.1.0, hive_generator ^2.0.1.
- `build_runner` is already configured (used for Freezed models).
- Freezed models (feature 001) are complete with 12 models, all using
  snake_case JSON keys via build.yaml.

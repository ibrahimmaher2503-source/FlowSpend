# Implementation Plan: Hive Local Models

**Branch**: `002-hive-local-models` | **Date**: 2026-02-23 | **Spec**: [spec.md](./spec.md)
**Input**: Feature specification from `/specs/002-hive-local-models/spec.md`

## Summary

Create 4 Hive local storage models (HiveTransaction, HiveWallet, HiveCategory,
HiveSyncQueueItem) with generated TypeAdapters, `toMap()`/`fromMap()` conversion
methods for Freezed interop, and register all adapters in HiveConfig. This
enables the offline-first architecture by providing the local persistence layer.

## Technical Context

**Language/Version**: Dart 3.5+, Flutter SDK ^3.5.0
**Primary Dependencies**: hive ^2.2.3, hive_flutter ^1.1.0, hive_generator ^2.0.1, build_runner
**Storage**: Hive (local binary storage on device)
**Testing**: flutter_test (built-in)
**Target Platform**: Android + iOS
**Project Type**: Mobile app (Flutter)
**Performance Goals**: N/A — Hive read/write is near-instant (<1ms per operation)
**Constraints**: Offline-first (Hive is the primary read source), backward-compatible HiveField indices
**Scale/Scope**: 4 Hive models (3 mirroring Freezed models + 1 sync queue), ~5 source files affected

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Status | Notes |
|-----------|--------|-------|
| I. Offline-First Architecture | PASS | This feature IS the offline-first local storage layer — directly implements Principle I |
| II. Dark-Only RTL Design System | N/A | Data layer — no UI components |
| III. Data Integrity via DB Triggers | PASS | Hive models are passive data containers; balance/progress logic stays in DB triggers |
| IV. Repository Pattern with Riverpod | PASS | Hive models are consumed by future repository LocalDs implementations |
| V. Security by Default | PASS | userId field preserved on all models; no service key usage |
| VI. Arabic-First Localization | PASS | Arabic name fields (nameAr) preserved in HiveWallet and HiveCategory |
| VII. Simplicity | PASS | Generated adapters via hive_generator; toMap/fromMap avoid manual serialization |

**Gate result**: ALL PASS — no violations, no complexity justifications needed.

### Post-Phase 1 Re-Check

| Principle | Status | Notes |
|-----------|--------|-------|
| I. Offline-First | PASS | All 3 entity models + sync queue enable the full offline write/read/sync cycle |
| III. Data Integrity | PASS | No Hive model modifies balance, installment progress, or streak |
| V. Security | PASS | userId is a stored field, not an auth assertion — RLS enforcement stays at Supabase layer |
| VII. Simplicity | PASS | 4 models, each under 300 lines; toMap/fromMap are simple key-value mappings |

## Project Structure

### Documentation (this feature)

```text
specs/002-hive-local-models/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
└── contracts/           # N/A — internal data layer, no external interfaces
```

### Source Code (repository root)

```text
lib/
├── core/
│   └── config/
│       └── hive_config.dart          # MODIFY — register 4 adapters
└── data/
    └── hive/                         # NEW directory
        ├── hive_transaction.dart     # NEW — HiveType(0), 29 fields
        ├── hive_wallet.dart          # NEW — HiveType(1), 13 fields
        ├── hive_category.dart        # NEW — HiveType(2), 12 fields
        └── hive_sync_queue_item.dart # NEW — HiveType(3), 6 fields
```

**Structure Decision**: Flutter mobile app structure per CLAUDE.md Section 4.
All Hive models in `lib/data/hive/` as specified in the project structure.
HiveConfig is in `lib/core/config/` per existing convention.

## Complexity Tracking

No violations — table intentionally empty.

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| (none)    |            |                                     |

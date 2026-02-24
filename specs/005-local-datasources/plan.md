# Implementation Plan: Local Datasources

**Branch**: `005-local-datasources` | **Date**: 2026-02-23 | **Spec**: [spec.md](./spec.md)
**Input**: Feature specification from `/specs/005-local-datasources/spec.md`

## Summary

Create 3 local datasource classes that wrap Hive box operations for the offline-first architecture. `TransactionLocalDs` provides CRUD + date-range filtering for cached transactions. `WalletLocalDs` provides standard CRUD for cached wallets. `SyncQueueDs` manages the offline change queue with retry-aware filtering. All classes are pure Dart, use `HiveConfig` box name constants, and open boxes lazily.

## Technical Context

**Language/Version**: Dart 3.5+, Flutter SDK ^3.5.0
**Primary Dependencies**: `hive_flutter ^1.x` (local storage), `hive ^2.x` (core)
**Storage**: Hive boxes — `transactions` (HiveTransaction), `wallets` (HiveWallet), `syncQueue` (HiveSyncQueueItem)
**Testing**: Not requested for this feature
**Target Platform**: Android + iOS (Flutter)
**Project Type**: Mobile app — data layer (local datasource sublayer)
**Performance Goals**: All local reads < 16ms (within a single frame). Hive operations are synchronous in-memory reads after box open.
**Constraints**: Offline-capable (Constitution I). No Flutter framework imports in datasource layer. No Riverpod. No print().
**Scale/Scope**: 3 new files, ~150 total lines. No UI changes. No remote calls.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

### Pre-Design Check

| # | Principle | Status | Notes |
|---|-----------|--------|-------|
| I | Offline-First Architecture | PASS | This feature IS the local leg of the offline-first pattern. Local datasources provide immediate reads/writes to Hive. |
| II | Dark-Only RTL Design System | N/A | No UI in this feature. |
| III | Data Integrity via Database Triggers | PASS | Local datasources store cached copies only. Balance/progress updates still flow through Supabase triggers on sync. |
| IV | Repository Pattern with Riverpod | PASS | These datasources are the `LocalDs` component injected into repository implementations. No Riverpod in datasource layer itself. |
| V | Security by Default | PASS | Local storage contains user's own cached data. No service_role key. No cross-user data access. |
| VI | Arabic-First Localization | N/A | No UI strings in this feature. |
| VII | Simplicity | PASS | 3 small files, no base class, no generics. Each datasource is standalone. |

**Gate result**: ALL PASS — proceed to Phase 0.

### Post-Design Check

| # | Principle | Status | Notes |
|---|-----------|--------|-------|
| I | Offline-First Architecture | PASS | Lazy box opening ensures boxes are available when needed. Data keyed by `id` for O(1) access. |
| II | Dark-Only RTL Design System | N/A | No UI. |
| III | Data Integrity via Database Triggers | PASS | Local datasources are read/write cache only. They do NOT update wallet balances or goal progress — that happens via Supabase triggers when the sync queue drains. |
| IV | Repository Pattern with Riverpod | PASS | Each datasource has a clean API matching what repositories need: getAll, insert, update, delete + domain-specific methods. |
| V | Security by Default | PASS | No network calls, no keys, no cross-user data. |
| VI | Arabic-First Localization | N/A | No UI. |
| VII | Simplicity | PASS | No shared base class. Each file is self-contained. Lazy box pattern is a single helper method per class. |

**Gate result**: ALL PASS — design is constitution-compliant.

## Project Structure

### Documentation (this feature)

```text
specs/005-local-datasources/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
└── checklists/
    └── requirements.md  # Spec validation
```

### Source Code (repository root)

```text
lib/data/datasources/local/
├── transaction_local_ds.dart    # HiveTransaction CRUD + date range
├── wallet_local_ds.dart         # HiveWallet CRUD
└── sync_queue_ds.dart           # HiveSyncQueueItem queue management
```

**Structure Decision**: All 3 files go in `lib/data/datasources/local/` per CLAUDE.md Section 4 project structure. The directory mirrors `lib/data/datasources/remote/` from feature 004. Each file imports its Hive model from `../../hive/` and `HiveConfig` from `../../../core/config/`.

## Complexity Tracking

> No violations — table not needed.

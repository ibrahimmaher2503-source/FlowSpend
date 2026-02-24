# Implementation Plan: Remote Datasources

**Branch**: `004-remote-datasources` | **Date**: 2026-02-23 | **Spec**: [spec.md](./spec.md)
**Input**: Feature specification from `/specs/004-remote-datasources/spec.md`

## Summary

Create 11 remote datasource classes in `lib/data/datasources/remote/`, one per
domain entity. Each class encapsulates all Supabase queries for its table,
accepts `SupabaseClient` as a constructor dependency, returns typed Freezed
models, and scopes every query to the authenticated user. This layer is the
"remote" leg of the triple-datasource pattern (remote + local + queue) defined
by Constitution Principle I.

## Technical Context

**Language/Version**: Dart 3.5+, Flutter SDK ^3.5.0
**Primary Dependencies**: supabase_flutter ^2.12.0, flutter_riverpod ^3.2.1
**Storage**: Supabase PostgreSQL (remote); no local storage in this feature
**Testing**: flutter_test (built-in)
**Target Platform**: Android + iOS
**Project Type**: Mobile app (Flutter)
**Performance Goals**: N/A — datasource layer is pass-through; latency is network-bound
**Constraints**: Must scope all queries to authenticated user via RLS; must use select-after-insert; must not expose service_role key
**Scale/Scope**: 11 new files (~1200 total lines), 0 files modified

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Status | Notes |
|-----------|--------|-------|
| I. Offline-First Architecture | N/A | Datasources are the "remote" component only — offline-first orchestration lives in repositories (future feature) |
| II. Dark-Only RTL Design System | N/A | No UI components |
| III. Data Integrity via DB Triggers | PASS | Datasources never update wallet.balance directly; transaction soft-delete sets is_deleted + deleted_at; trigger-managed fields (paid_installments, current_amount, streak) are not mutated by datasource code |
| IV. Repository Pattern with Riverpod | PASS | Each datasource is a pure dependency injected via constructor; repositories will compose remote + local + queue datasources |
| V. Security by Default | PASS | All queries include `eq('user_id', userId)`; `currentUserId` getter enforces auth; no service_role key; RLS as server-side guard |
| VI. Arabic-First Localization | N/A | No UI text |
| VII. Simplicity | PASS | One class per table, no abstractions, no base class — each file is self-contained ~80-150 lines |

**Gate result**: ALL PASS — no violations, no complexity justifications needed.

### Post-Phase 1 Re-Check

| Principle | Status | Notes |
|-----------|--------|-------|
| I. Offline-First | N/A | Remote datasources are one leg of the pattern; offline logic is not in scope |
| III. Data Integrity | PASS | No direct wallet.balance writes; softDelete uses update (not delete); contribute uses direct update on savings_goals.current_amount (trigger-managed fields like is_completed remain DB-side) |
| IV. Repository Pattern | PASS | Each datasource is a plain class with SupabaseClient dependency; no Riverpod providers in datasource layer — providers will be added in the repository feature |
| V. Security | PASS | Every query scopes to userId; insert passes userId; no service_role key |
| VII. Simplicity | PASS | 11 files, each 80-150 lines, no shared base class, no generics — straightforward Supabase API calls |

## Project Structure

### Documentation (this feature)

```text
specs/004-remote-datasources/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
├── contracts/           # N/A — internal infrastructure, no external interfaces
└── tasks.md             # Phase 2 output (/speckit.tasks)
```

### Source Code (repository root)

```text
lib/
└── data/
    ├── supabase_client.dart                    # EXISTS — provides supabase, currentUserId
    ├── models/                                 # EXISTS — 12 Freezed models
    └── datasources/
        └── remote/
            ├── transaction_remote_ds.dart       # NEW — FR-001
            ├── wallet_remote_ds.dart            # NEW — FR-002
            ├── category_remote_ds.dart          # NEW — FR-003
            ├── profile_remote_ds.dart           # NEW — FR-004
            ├── subscription_remote_ds.dart      # NEW — FR-005
            ├── installment_remote_ds.dart       # NEW — FR-006
            ├── asset_remote_ds.dart             # NEW — FR-007
            ├── savings_goal_remote_ds.dart      # NEW — FR-008
            ├── recurring_remote_ds.dart         # NEW — FR-009
            ├── shopping_list_remote_ds.dart      # NEW — FR-010
            └── impulse_buy_remote_ds.dart       # NEW — FR-011
```

**Structure Decision**: Flutter mobile app structure per CLAUDE.md Section 4.
All files in `lib/data/datasources/remote/` as specified in project structure.

## Complexity Tracking

No violations — table intentionally empty.

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| (none)    |            |                                     |

# Implementation Plan: Freezed Data Models

**Branch**: `001-freezed-data-models` | **Date**: 2026-02-23 | **Spec**: [spec.md](./spec.md)
**Input**: Feature specification from `/specs/001-freezed-data-models/spec.md`

## Summary

Correct and complete all 12 Freezed data models to exactly match the CLAUDE.md
schema definition (Section 7). Add `build.yaml` for automatic camelCase-to-snake_case
JSON key mapping (Supabase PostgreSQL compatibility). Add `unknown` fallback variant
to all 9 enums per clarification decision. Regenerate all code via `build_runner`.

## Technical Context

**Language/Version**: Dart 3.5+, Flutter SDK ^3.5.0
**Primary Dependencies**: freezed ^2.5.2, json_serializable ^6.8.0, freezed_annotation ^2.4.4, json_annotation ^4.9.0, build_runner
**Storage**: Supabase PostgreSQL (remote, schema not yet created) + Hive (local)
**Testing**: flutter_test (built-in)
**Target Platform**: Android + iOS
**Project Type**: Mobile app (Flutter)
**Performance Goals**: N/A — data model serialization is near-instant
**Constraints**: Offline-first (dual storage), RTL Arabic UI, dark-only theme
**Scale/Scope**: 12 data entities, 10 enums (9 existing + 1 new InstallmentProvider), ~25 source files modified
**Schema Source**: Developer-provided database schema SQL (14 tables, 7 views, triggers, RLS)

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Status | Notes |
|-----------|--------|-------|
| I. Offline-First Architecture | PASS | Models support both Supabase JSON and Hive Map via `fromJson`/`fromMap` alias |
| II. Dark-Only RTL Design System | N/A | Data layer — no UI components |
| III. Data Integrity via DB Triggers | PASS | Models are passive data containers; no balance/progress mutation logic |
| IV. Repository Pattern with Riverpod | PASS | Models consumed by future repositories; this task creates only the model layer |
| V. Security by Default | PASS | `userId` field on every entity enables RLS filtering; no service key usage |
| VI. Arabic-First Localization | PASS | Models include `nameAr` fields where applicable; no UI strings in models |
| VII. Simplicity | PASS | Pure Freezed data containers; each file well under 300 lines |

**Gate result**: ALL PASS — no violations, no complexity justifications needed.

### Post-Phase 1 Re-Check

| Principle | Status | Notes |
|-----------|--------|-------|
| I. Offline-First | PASS | `fromMap` alias preserved on all 12 models |
| III. Data Integrity | PASS | No model performs balance, installment, or streak calculations |
| V. Security | PASS | No hardcoded user IDs; `userId` is a required field |
| VI. Arabic-First | PASS | `nameAr` on Wallet, Category, SavingsGoal; no inline Arabic strings |
| VII. Simplicity | PASS | `build.yaml` global config avoids 100+ `@JsonKey` annotations |

## Project Structure

### Documentation (this feature)

```text
specs/001-freezed-data-models/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
└── contracts/           # N/A — internal data layer, no external interfaces
```

### Source Code (repository root)

```text
build.yaml                                  # NEW — json_serializable snake_case config

lib/
├── core/
│   └── enums/                              # 10 enum files (9 MODIFY + 1 NEW)
│       ├── transaction_type.dart
│       ├── category_type.dart
│       ├── wallet_type.dart
│       ├── mood_type.dart
│       ├── transaction_source.dart
│       ├── asset_type.dart
│       ├── billing_cycle.dart
│       ├── frequency_type.dart
│       ├── impulse_decision.dart
│       └── installment_provider.dart       # NEW — valu/aman/bank/other/unknown
└── data/
    └── models/                             # 12 model files (MODIFY — correct fields)
        ├── profile_model.dart
        ├── wallet_model.dart
        ├── category_model.dart
        ├── transaction_model.dart
        ├── subscription_model.dart
        ├── installment_model.dart
        ├── asset_model.dart
        ├── savings_goal_model.dart
        ├── recurring_transaction_model.dart
        ├── shopping_item_model.dart
        ├── impulse_buy_model.dart
        └── net_worth_model.dart
```

**Structure Decision**: Flutter mobile app structure per CLAUDE.md Section 4. All
models in `lib/data/models/`, all enums in `lib/core/enums/`. Single `build.yaml`
at project root for global JSON serialization config (snake_case field rename).

## Complexity Tracking

No violations — table intentionally empty.

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| (none)    |            |                                     |

# Implementation Plan: Supabase Client Singleton

**Branch**: `003-supabase-client` | **Date**: 2026-02-23 | **Spec**: [spec.md](./spec.md)
**Input**: Feature specification from `/specs/003-supabase-client/spec.md`

## Summary

Create a centralized Supabase client accessor in `lib/data/supabase_client.dart`
with a Riverpod provider (`supabaseClientProvider`) and convenience helpers
(`currentUserId`, `isAuthenticated`, static `supabase` getter). This provides
the single entry point for all backend access across the app, enforcing
Constitution Principle V (Security by Default) by throwing on unauthenticated
access to `currentUserId`.

## Technical Context

**Language/Version**: Dart 3.5+, Flutter SDK ^3.5.0
**Primary Dependencies**: supabase_flutter ^2.12.0, flutter_riverpod ^3.2.1
**Storage**: N/A — this is a client accessor, not a storage layer
**Testing**: flutter_test (built-in)
**Target Platform**: Android + iOS
**Project Type**: Mobile app (Flutter)
**Performance Goals**: N/A — accessor returns pre-initialized singleton (<1ms)
**Constraints**: Must not expose service_role key; must throw on unauthenticated userId access
**Scale/Scope**: 1 new file (~50 lines), 0 files modified

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Status | Notes |
|-----------|--------|-------|
| I. Offline-First Architecture | N/A | Client accessor only — offline-first logic lives in repositories |
| II. Dark-Only RTL Design System | N/A | No UI components |
| III. Data Integrity via DB Triggers | N/A | No data mutation |
| IV. Repository Pattern with Riverpod | PASS | Provides Riverpod provider for dependency injection; repositories will depend on this |
| V. Security by Default | PASS | Uses anon key only (from AppConfig); throws on unauthenticated userId; no service_role key |
| VI. Arabic-First Localization | N/A | No UI text |
| VII. Simplicity | PASS | Single file, ~50 lines, no abstractions beyond what's needed |

**Gate result**: ALL PASS — no violations, no complexity justifications needed.

### Post-Phase 1 Re-Check

| Principle | Status | Notes |
|-----------|--------|-------|
| IV. Repository Pattern | PASS | `supabaseClientProvider` is a standard Riverpod Provider; repositories consume via `ref.watch` |
| V. Security | PASS | `currentUserId` throws if no session — prevents silent null/empty userId in RLS-protected queries |
| VII. Simplicity | PASS | 1 file, 3 accessors, no over-engineering |

## Project Structure

### Documentation (this feature)

```text
specs/003-supabase-client/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output (minimal — no entities)
├── quickstart.md        # Phase 1 output
└── contracts/           # N/A — internal infrastructure, no external interfaces
```

### Source Code (repository root)

```text
lib/
└── data/
    └── supabase_client.dart   # NEW — provider + helpers
```

**Structure Decision**: Flutter mobile app structure per CLAUDE.md Section 4.
Single file in `lib/data/` as specified in project structure.

## Complexity Tracking

No violations — table intentionally empty.

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| (none)    |            |                                     |

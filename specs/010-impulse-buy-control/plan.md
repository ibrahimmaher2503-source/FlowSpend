# Implementation Plan: Impulse Buy Control — 30-Day Waiting List

**Branch**: `010-impulse-buy-control` | **Date**: 2026-02-24 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `/specs/010-impulse-buy-control/spec.md`

**Note**: This template is filled in by the `/speckit.plan` command. See `.specify/templates/plan-template.md` for the execution workflow.

## Summary

Implement a 30-day waiting list for impulse purchases that helps users delay gratification and reduce impulse buying. Users add items they want to buy, wait 30 days while seeing visual countdown progress with color-coded transitions, then decide whether to purchase (redirects to AddTransaction) or resist (triggers celebration animation). The feature tracks resistance statistics and displays total savings from resisted purchases.

**Technical Approach**: Standard Flutter offline-first CRUD with Freezed models, Hive local storage, Supabase remote sync, Riverpod state management, and custom countdown timer widget with animated progress indicator.

## Technical Context

**Language/Version**: Dart 3.5+, Flutter SDK ^3.5.0
**Primary Dependencies**: flutter_riverpod ^3.x, freezed + json_serializable, hive_flutter ^1.x, supabase_flutter ^2.x, go_router ^17.x
**Storage**: Hive (local offline-first cache), Supabase PostgreSQL (remote sync with RLS)
**Testing**: Flutter test framework (unit tests for models/repos, widget tests for UI, integration tests for full flows)
**Target Platform**: Android + iOS (Flutter mobile app)
**Project Type**: Mobile app feature module
**Performance Goals**: <2s item addition, <2s celebration animation, 100+ items without degradation, countdown updates every 5 minutes
**Constraints**: Offline-first (Hive writes instant, Supabase async), RTL dark theme only, Arabic-first localization, Cairo font mandatory
**Scale/Scope**: Per-user feature (individual impulse buy lists), ~10 new files, integrates with existing AddTransaction screen

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

### Principle I: Offline-First Architecture ✅ PASS

- **Write flow**: Add item → write to `HiveImpulseBuy` immediately → enqueue in `HiveSyncQueue` → return success → background Supabase insert
- **Read flow**: Return Hive cache immediately → background fetch Supabase → update Hive → UI reacts via Riverpod
- **Repository pattern**: `ImpulseBuyRepository` with `ImpulseBuyRemoteDs`, `ImpulseBuyLocalDs`, `SyncQueueDs`
- **Conflict resolution**: Last-write-wins via `updated_at` timestamp
- **No blocking**: UI never waits for network — all operations return instantly from local storage

### Principle II: Dark-Only RTL Design System ✅ PASS

- All colors from `AppColors` (primary purple #6C63FF for countdown 0-7 days, amber #F59E0B for 8-20 days, green #10B981 for 21-30 days)
- Cairo font for all text (item names, countdown labels, decision prompts)
- RTL layout enforced (countdown cards, decision buttons, archive tabs flow right-to-left)
- Component specs: Custom `ImpulseBuyCard` follows card design (20px radius, #1A1830 background, #2D2A4A border)
- Custom `CountdownTimer` widget with circular arc progress and color transitions

### Principle III: Data Integrity via Database Triggers ✅ PASS (N/A)

- No wallet balance updates in this feature
- No installment/savings progress modifications
- Uses soft delete pattern: `is_deleted = true`, `deleted_at = now()`
- Decision flow updates `decision` enum and `decided_at` timestamp only
- No trigger conflicts — impulse_buys table is independent

### Principle IV: Repository Pattern with Riverpod ✅ PASS

- Abstract `ImpulseBuyRepository` interface defines contract
- `ImpulseBuyRepositoryImpl` injects `ImpulseBuyRemoteDs`, `ImpulseBuyLocalDs`, `SyncQueueDs`
- Riverpod `Provider<ImpulseBuyRepository>` exposes implementation
- `AsyncNotifierProvider` for impulse buy list state (handles loading/data/error)
- Filtered providers for waiting/bought/resisted tabs

### Principle V: Security by Default ✅ PASS

- RLS enabled on `impulse_buys` table with `auth.uid() = user_id` policy
- All queries pass `user_id` from `auth.currentUser`
- No service key exposure in client code
- No sensitive data in impulse buy items (prices are estimates, optional)

### Principle VI: Arabic-First Localization ✅ PASS

- All UI text in `app_strings.dart`: decision prompts, tab labels, empty states
- RTL layout for countdown cards and decision buttons
- Arabic number format: `١٢,٤٥٠ ج.م` for savings total (user preference toggle)
- Arabic date display for `added_at` and `decided_at` timestamps
- Cairo font mandatory for all text widgets

### Principle VII: Simplicity — Minimum Effort, Maximum Clarity ✅ PASS

- Single responsibility: each file <300 lines (models ~50, widgets ~100, providers ~80, screens ~200)
- No over-engineering: standard CRUD operations, basic countdown logic
- Clear separation: models, datasources, repositories, providers, screens, widgets
- Countdown timer is a simple stateful widget with periodic updates (no complex animation controller)
- Decision celebration uses simple AnimatedContainer + fade transitions (no Lottie/Rive)
- Const constructors for all immutable widgets

**GATE RESULT**: ✅ ALL PRINCIPLES SATISFIED — No violations, proceed to Phase 0 research

## Project Structure

### Documentation (this feature)

```text
specs/010-impulse-buy-control/
├── plan.md              # This file (/speckit.plan command output)
├── research.md          # Phase 0 output (animation patterns, countdown logic, offline sync)
├── data-model.md        # Phase 1 output (ImpulseBuyItem entity, enums, relationships)
├── quickstart.md        # Phase 1 output (test scenarios for add/countdown/decide flows)
├── contracts/           # Phase 1 output (N/A for internal feature - no external API)
└── tasks.md             # Phase 2 output (/speckit.tasks command - NOT created by /speckit.plan)
```

### Source Code (repository root)

```text
lib/
├── core/
│   ├── constants/
│   │   └── app_strings.dart             # [MODIFIED] Add: impulseBuyTitle, waitingListTab, boughtTab,
│   │                                    #            resistedTab, decisionPrompt, buyButton, resistButton,
│   │                                    #            addImpulseItem, itemName, estimatedPrice, itemUrl,
│   │                                    #            imageUrl, priceNotSpecified, totalSavings
│   ├── enums/
│   │   └── impulse_decision.dart        # [NEW] pending/bought/resisted enum
│   └── router/
│       ├── app_router.dart              # [MODIFIED] Add /impulse-buy route
│       └── app_routes.dart              # [MODIFIED] Add impulseBuy constant
│
├── data/
│   ├── models/
│   │   ├── impulse_buy_model.dart       # [NEW] Freezed model
│   │   ├── impulse_buy_model.freezed.dart
│   │   └── impulse_buy_model.g.dart
│   ├── hive/
│   │   ├── hive_impulse_buy.dart        # [NEW] Hive adapter model
│   │   └── hive_impulse_buy.g.dart
│   ├── datasources/
│   │   ├── local/
│   │   │   └── impulse_buy_local_ds.dart  # [NEW] Hive CRUD
│   │   └── remote/
│   │       └── impulse_buy_remote_ds.dart # [NEW] Supabase CRUD
│   └── repositories/
│       ├── impulse_buy_repository.dart  # [NEW] Abstract + Impl
│       └── providers.dart               # [MODIFIED] Add impulse buy repo provider
│
├── features/
│   └── impulse_buy/
│       ├── screens/
│       │   └── impulse_buy_screen.dart  # [NEW] Main screen with 3 tabs
│       ├── widgets/
│       │   ├── impulse_buy_card.dart    # [NEW] Card with countdown timer
│       │   ├── countdown_timer.dart     # [NEW] Circular arc progress widget
│       │   ├── decision_prompt.dart     # [NEW] Buy/Resist buttons
│       │   ├── celebration_overlay.dart # [NEW] Emoji + confetti animation
│       │   └── add_impulse_item_sheet.dart # [NEW] Bottom sheet form
│       └── providers/
│           ├── impulse_buy_provider.dart # [NEW] AsyncNotifier for list state
│           └── impulse_buy_state.dart   # [NEW] State classes
│
└── shared/
    └── widgets/
        └── [no changes - reuse existing AppScaffold, AppFab, etc.]

test/
├── data/
│   ├── models/
│   │   └── impulse_buy_model_test.dart  # [NEW] fromJson/toJson roundtrip
│   └── repositories/
│       └── impulse_buy_repository_test.dart # [NEW] offline-first logic
└── features/
    └── impulse_buy/
        ├── widgets/
        │   └── countdown_timer_test.dart # [NEW] countdown calculation accuracy
        └── screens/
            └── impulse_buy_screen_test.dart # [NEW] tab switching, empty state
```

**Structure Decision**: Standard Flutter feature module following existing FlowSpend architecture (lib/features/{feature}). Reuses shared widgets and follows established patterns for models (Freezed), storage (Hive + Supabase), and state (Riverpod). Countdown timer is a new custom widget, but celebration animation uses basic Flutter animations (no external packages needed beyond what's already in pubspec.yaml).

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

**No violations** — This feature fully complies with all constitution principles. No complexity justification needed.

---

**STATUS**: Constitution gates passed ✅ — Ready for Phase 0 research

---

## Post-Design Constitution Re-Check

*Re-evaluated after Phase 1 design (data-model.md, research.md, quickstart.md)*

### Principle I: Offline-First Architecture ✅ STILL PASS

**Design confirms**:
- `ImpulseBuyLocalDs` writes to Hive immediately (instant response)
- `ImpulseBuyRemoteDs` attempts Supabase async
- `SyncQueueDs` enqueues failed operations for retry
- Repository follows standard pattern from wallet_repository.dart
- No blocking network calls in UI flow

### Principle II: Dark-Only RTL Design System ✅ STILL PASS

**Design confirms**:
- All colors via AppColors constants (primary, accent, success)
- Cairo font specified for all text widgets
- RTL layout in countdown cards and tab navigation
- Custom widgets (CountdownTimer, ImpulseBuyCard) follow design tokens

### Principle III: Data Integrity via Database Triggers ✅ STILL PASS (N/A)

**Design confirms**:
- No wallet balance manipulation
- Soft delete pattern implemented (is_deleted flag)
- No trigger dependencies or conflicts
- Independent table with standard CRUD

### Principle IV: Repository Pattern with Riverpod ✅ STILL PASS

**Design confirms**:
- Abstract `ImpulseBuyRepository` interface defined
- Concrete implementation with triple datasource injection
- `AsyncNotifierProvider` for state management
- Filtered providers for tab-specific data

### Principle V: Security by Default ✅ STILL PASS

**Design confirms**:
- RLS policy: `auth.uid() = user_id` in data-model.md
- All queries pass user_id from auth.currentUser
- No service key exposure
- Indexes include user_id for efficient RLS filtering

### Principle VI: Arabic-First Localization ✅ STILL PASS

**Design confirms**:
- All UI strings in app_strings.dart (decision prompts, tab labels)
- RTL layout in quickstart scenarios
- Cairo font in all text styles
- Arabic date/currency formatting

### Principle VII: Simplicity — Minimum Effort, Maximum Clarity ✅ STILL PASS

**Design confirms**:
- File structure: ~10 new files, each <300 lines
- No over-engineering: Standard CRUD + Timer.periodic for countdown
- Clear separation: models, datasources, repositories, providers, screens, widgets
- Reuses existing components (AddTransaction, AppScaffold patterns)

**FINAL GATE RESULT**: ✅ ALL PRINCIPLES SATISFIED — Design fully compliant, ready for implementation

---

## Phase 0-1 Completion Summary

**Research Decisions Made**: 7
1. Countdown timer: StatefulWidget + Timer.periodic
2. Date arithmetic: DateTime.add(Duration(days: 30))
3. Celebration animation: Built-in Flutter animations
4. Offline sync: Standard triple-datasource pattern
5. Color transitions: Discrete thresholds at 7 and 20 days
6. Decision prompt: Inline card display with glowing border
7. Archive tabs: Single provider with filtered computed providers

**Data Model Entities**: 1 (ImpulseBuyItem)
**Enums Defined**: 1 (ImpulseDecision: pending/bought/resisted)
**Database Schema**: Supabase table with 4 indexes + RLS policies
**Test Scenarios**: 10 comprehensive quickstart scenarios

**Agent Context**: Updated in CLAUDE.md

**Artifacts Generated**:
- ✅ `specs/010-impulse-buy-control/plan.md` (this file)
- ✅ `specs/010-impulse-buy-control/research.md` (7 decisions)
- ✅ `specs/010-impulse-buy-control/data-model.md` (ImpulseBuyItem entity)
- ✅ `specs/010-impulse-buy-control/quickstart.md` (10 test scenarios)
- ⏭️ `contracts/` (skipped - internal feature, no external API)

**Next Step**: Run `/speckit.tasks` to generate implementation task list organized by user story

<!--
SYNC IMPACT REPORT
==================
Version change: N/A (initial) → 1.0.0
Modified principles: N/A (first ratification)
Added sections:
  - Core Principles (7 principles)
  - Technology Constraints
  - Development Workflow
  - Governance
Removed sections: N/A
Templates requiring updates:
  - .specify/templates/plan-template.md         ✅ compatible (Constitution Check section exists)
  - .specify/templates/spec-template.md         ✅ compatible (no constitution-specific refs needed)
  - .specify/templates/tasks-template.md        ✅ compatible (phase structure aligns with principles)
  - .specify/templates/checklist-template.md    ✅ compatible (generic template)
  - .specify/templates/agent-file-template.md   ✅ compatible (generic template)
Follow-up TODOs: None
-->

# FlowSpend Constitution

## Core Principles

### I. Offline-First Architecture (NON-NEGOTIABLE)

Every user action MUST produce an immediate local result before any
network request. The UI MUST never block on Supabase or any remote call.

- **Write flow**: User action → write to Hive immediately → enqueue in
  `HiveSyncQueue` → return success to UI → background: attempt Supabase →
  on success: remove from queue.
- **Read flow**: Return Hive cache immediately → background: fetch from
  Supabase → update Hive → UI reacts via Riverpod state.
- **Conflict resolution**: Last-write-wins based on `updated_at` timestamp.
- **Connectivity**: `SyncService` MUST listen to connectivity changes and
  drain the queue on reconnect with a maximum of 3 retries per item.
- Every repository implementation MUST follow the `local + remote + queue`
  triple-datasource pattern.

### II. Dark-Only RTL Design System

FlowSpend ships a single dark theme with right-to-left layout. No light
theme, no LTR fallback.

- All colors MUST come from `AppColors` constants — never hardcode hex
  values in widgets.
- All text MUST use the Cairo font family — never use the default system
  font or any other typeface.
- All spacing, radius, and shadow values MUST come from `AppSpacing`,
  `AppRadius`, and `AppShadows` constants respectively.
- Component specs (Card, GlassCard, PrimaryButton, FAB, CategoryIcon,
  ProgressBar, BottomNav) MUST match the design system tokens exactly.
- RTL directionality MUST be set at the root `MaterialApp.router` widget.

### III. Data Integrity via Database Triggers

Wallet balances, installment progress, savings goal progress, and streak
tracking are maintained exclusively by Supabase database triggers.

- Application code MUST never update `wallets.balance` directly — all
  balance changes MUST flow through transaction insert/update/delete.
- Transactions MUST only be soft-deleted: set `is_deleted = true` and
  `deleted_at = now()`. Hard deletes are forbidden.
- Soft-deleted records are recoverable within 30 days.
- Installment `paid_installments` and savings goal `current_amount` MUST
  only change via their respective transaction trigger paths.
- Streak days MUST only increment when `last_streak_date` equals yesterday;
  a gap greater than 1 day resets the streak to 1.

### IV. Repository Pattern with Riverpod

Every data-access feature MUST use an abstract repository interface with
a concrete offline-first implementation.

- Abstract class defines the contract (getAll, insert, update, softDelete).
- Implementation injects three datasources: `RemoteDs`, `LocalDs`,
  `SyncQueueDs`.
- Riverpod `Provider<XRepository>` exposes the implementation; consumers
  MUST depend on the abstract type.
- State providers MUST use `StateNotifierProvider` or
  `AsyncNotifierProvider` for async state, handling all three
  `AsyncValue` states: data, loading, error.
- Filtered/derived data MUST use computed `Provider` that watches
  upstream providers.

### V. Security by Default

Every data operation MUST respect Supabase Row Level Security. No
exceptions.

- Every table has RLS enabled with policy: `auth.uid() = user_id`.
- Application code MUST always pass `user_id` from `auth.currentUser` —
  never hardcode or assume a user ID.
- The `SUPABASE_SERVICE_KEY` (service role) MUST never appear in Flutter
  client code — it is restricted to server-side Edge Functions only.
- Biometric authentication (fingerprint / Face ID) MUST be available as
  an opt-in security layer.
- Privacy mode MUST blur amounts in the UI only — underlying data in the
  database remains unchanged. Fake-screen mode shows 50-70% of real
  amounts (UI-only transformation).

### VI. Arabic-First Localization

All user-facing text MUST be in Arabic. The app targets Egypt (locale
`ar_EG`).

- RTL layout is enforced at the root widget level.
- All UI strings MUST be defined in `app_strings.dart` — never hardcode
  Arabic text directly in widget files.
- Numbers: use Western digits (0-9) by default; Eastern Arabic digits
  (٠-٩) as a user preference toggle.
- Currency format: `١٢,٤٥٠ ج.م` or `12,450 EGP`.
- Dates: `الثلاثاء، ٢٠ يناير ٢٠٢٥` using Arabic month and day names.
- Cairo font MUST be applied to every text widget — no fallback to system
  font is acceptable.

### VII. Simplicity — Minimum Effort, Maximum Clarity

Every architectural and code decision MUST favor the simplest solution
that meets requirements. Complexity MUST be explicitly justified.

- Maximum file length: 300 lines. Split into separate files if exceeded.
- Maximum `build()` method length: 80 lines. Extract sub-widgets.
- No business logic in `build()` — separate into providers/notifiers.
- No `print()` — use `developer.log()` or a structured logger.
- No `WidgetsBinding.instance.addPostFrameCallback` for navigation —
  use `ref.listen` in Riverpod instead.
- No `BuildContext` usage across async gaps without a `mounted` check.
- Prefer `const` constructors wherever possible.
- Use named parameters for widgets with more than 2 parameters.

## Technology Constraints

The following technology stack is locked for FlowSpend v1.x. Changes to
this stack constitute a MAJOR constitution amendment.

| Layer | Technology | Version Lock |
|---|---|---|
| Framework | Flutter (Android + iOS) | SDK ^3.5.0 |
| State Management | flutter_riverpod + riverpod_annotation | ^3.x |
| Navigation | go_router | ^17.x |
| Local Storage | hive_flutter | ^1.x |
| Backend | supabase_flutter | ^2.x |
| Models | freezed + json_serializable | latest |
| Background Tasks | workmanager | latest |
| Notifications | flutter_local_notifications | latest |
| Charts | fl_chart | latest |
| Voice | speech_to_text | latest |
| OCR | google_mlkit_text_recognition | latest |
| AI | google_generative_ai (Gemini 1.5 Flash) | latest |
| Font | Cairo (via google_fonts) | always |

**Prohibited practices** (violations are constitution breaches):

- Never use a light theme or allow theme switching.
- Never hard-delete transactions — soft delete only.
- Never update `wallets.balance` directly.
- Never hardcode `user_id`.
- Never skip RLS on any Supabase query.
- Never block the UI waiting for a network response.
- Never expose the Supabase service role key in client code.
- Never use percentage-based width for Supabase table columns.
- Never use Arabic text as inline string literals — use `app_strings.dart`.

## Development Workflow

### File & Naming Conventions

- **Files**: `snake_case.dart`
- **Classes**: `PascalCase`
- **Variables**: `camelCase`
- **Constants**: `kCamelCase` or `SCREAMING_SNAKE` for enum values
- **Project structure**: MUST follow the directory layout defined in
  CLAUDE.md Section 4 — no ad-hoc directories.

### Testing Discipline

Every feature MUST pass the following checks before merge:

1. Model `fromJson` / `toJson` roundtrip succeeds.
2. Repository insert writes to local storage immediately.
3. Repository insert attempts Supabase call.
4. Offline insert adds item to sync queue.
5. Provider loading state is rendered.
6. Provider error state is rendered with a retry action.
7. Widget renders correctly in RTL.
8. Amounts display correct color (income = `secondary`, expense = `danger`).
9. Empty state is shown when no data exists.
10. Cairo font is applied to all text.

### Notification Limits

- Maximum 2 notifications per day per user.
- Bills channel: high priority.
- Insights channel: low priority.

### Reimbursable Transaction Rules

- Reimbursable transactions MUST NOT deduct from personal budget stats.
- They appear only in `v_reimbursements` view.
- On settlement: create a matching income transaction.

### Recurring Transaction Rules

- `auto_add = false` → send notification, user confirms.
- `auto_add = true` → create transaction silently.

### Impulse Buy Rules

- `decision_date = added_at + 30 days`.
- On expiry: prompt user with decision dialog.
- Resisted decisions increment the gamification resisted count.

## Governance

This constitution is the highest-authority document for FlowSpend
development. All code, reviews, and architectural decisions MUST comply
with the principles defined above.

**Amendment procedure**:

1. Propose the change with rationale and impact analysis.
2. Update this constitution file with the amendment.
3. Increment the version following semantic versioning:
   - **MAJOR**: Principle removal, redefinition, or backward-incompatible
     governance change.
   - **MINOR**: New principle or section added, material expansion of
     existing guidance.
   - **PATCH**: Clarification, wording fix, non-semantic refinement.
4. Update `LAST_AMENDED_DATE` to the amendment date.
5. Propagate changes to dependent templates (plan, spec, tasks) and
   update the Sync Impact Report at the top of this file.

**Compliance**:

- Every pull request and code review MUST verify compliance with these
  principles.
- Added complexity MUST be justified in a Complexity Tracking table
  (see plan template).
- Runtime development guidance lives in `CLAUDE.md` — this constitution
  defines the non-negotiable rules that CLAUDE.md implements.

**Version**: 1.0.0 | **Ratified**: 2026-02-23 | **Last Amended**: 2026-02-23

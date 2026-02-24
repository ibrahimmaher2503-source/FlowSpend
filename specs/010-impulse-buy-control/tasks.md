# Tasks: Impulse Buy Control — 30-Day Waiting List

**Input**: Design documents from `/specs/010-impulse-buy-control/`
**Prerequisites**: plan.md, spec.md, research.md, data-model.md, quickstart.md

**Tests**: No test tasks included - tests not explicitly requested in specification

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)
- Include exact file paths in descriptions

## Path Conventions

- Flutter project at repository root
- Source code: `lib/`
- Tests: `test/`
- Design docs: `specs/010-impulse-buy-control/`

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic structure for impulse buy feature

- [ ] T001 Create feature directory structure `lib/features/impulse_buy/` with subdirectories: screens/, widgets/, providers/
- [ ] T002 [P] Add ImpulseDecision enum in `lib/core/enums/impulse_decision.dart` with values: pending, bought, resisted
- [ ] T003 [P] Add required AppStrings constants in `lib/core/constants/app_strings.dart`: impulseBuyTitle, waitingListTab, boughtTab, resistedTab, decisionPrompt, buyButton, resistButton, addImpulseItem, itemName, estimatedPrice, itemUrl, imageUrl, priceNotSpecified, totalSavings
- [ ] T004 Add impulse buy route in `lib/core/router/app_routes.dart`: `static const impulseBuy = '/impulse-buy'`
- [ ] T005 Add impulse buy route configuration in `lib/core/router/app_router.dart` with GoRoute pointing to ImpulseBuyScreen

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core data layer and repository that ALL user stories depend on

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [ ] T006 [P] Create ImpulseBuyModel Freezed model in `lib/data/models/impulse_buy_model.dart` with all fields from data-model.md (id, userId, name, estimatedPrice, url, imageUrl, addedAt, decisionDate, decision, decidedAt, createdAt, updatedAt, isDeleted, deletedAt)
- [ ] T007 [P] Create HiveImpulseBuy adapter in `lib/data/hive/hive_impulse_buy.dart` with @HiveType (verify typeId in hive_config.dart) and all @HiveField annotations
- [ ] T008 Run build_runner to generate Freezed and Hive code: `flutter pub run build_runner build --delete-conflicting-outputs`
- [ ] T009 Register HiveImpulseBuy adapter in `lib/core/config/hive_config.dart` in HiveConfig.registerAdapters() method
- [ ] T010 [P] Create ImpulseBuyLocalDs in `lib/data/datasources/local/impulse_buy_local_ds.dart` with Hive CRUD operations (getAll, insert, update, delete)
- [ ] T011 [P] Create ImpulseBuyRemoteDs in `lib/data/datasources/remote/impulse_buy_remote_ds.dart` with Supabase CRUD operations (getAll, insert, update, delete) using 'impulse_buys' table
- [ ] T012 Create ImpulseBuyRepository abstract interface in `lib/data/repositories/impulse_buy_repository.dart` with methods: getAll, insert, update, softDelete
- [ ] T013 Implement ImpulseBuyRepositoryImpl in same file with triple-datasource pattern (LocalDs + RemoteDs + SyncQueue) following offline-first architecture from research.md
- [ ] T014 Add ImpulseBuyRepository provider in `lib/data/repositories/providers.dart`: `Provider<ImpulseBuyRepository>`

**Checkpoint**: Foundation ready - user story implementation can now begin in parallel

---

## Phase 3: User Story 1 - Add Item to Waiting List (Priority: P1) 🎯 MVP

**Goal**: User can add an item they want to buy impulsively to a 30-day waiting list with countdown timer

**Independent Test**: User taps FAB, fills name + price, saves; item appears in waiting list with ~30 days remaining and purple countdown

### Implementation for User Story 1

- [ ] T015 [P] [US1] Create ImpulseBuyState classes in `lib/features/impulse_buy/providers/impulse_buy_state.dart`: ImpulseBuyInitial, ImpulseBuyLoading, ImpulseBuyLoaded, ImpulseBuyError
- [ ] T016 [P] [US1] Create ImpulseBuyNotifier AsyncNotifier in `lib/features/impulse_buy/providers/impulse_buy_provider.dart` with methods: loadItems, addItem, updateItem, deleteItem
- [ ] T017 [P] [US1] Create impulseBuyProvider in same file: `AsyncNotifierProvider<ImpulseBuyNotifier, List<ImpulseBuyModel>>`
- [ ] T018 [P] [US1] Create filtered provider waitingItemsProvider in same file that filters items where decision == ImpulseDecision.pending
- [ ] T019 [P] [US1] Create AddImpulseItemSheet bottom sheet widget in `lib/features/impulse_buy/widgets/add_impulse_item_sheet.dart` with form fields: name (required), estimatedPrice (optional), url (optional), imageUrl (optional)
- [ ] T020 [US1] Implement form validation in AddImpulseItemSheet: name min 1 char, estimatedPrice >= 0 if provided, valid URL format if provided
- [ ] T021 [US1] Create ImpulseBuyScreen scaffold in `lib/features/impulse_buy/screens/impulse_buy_screen.dart` with AppBar, TabBarView (3 tabs: waiting/bought/resisted), and FAB
- [ ] T022 [US1] Wire up FAB in ImpulseBuyScreen to show AddImpulseItemSheet modal
- [ ] T023 [US1] Implement addItem logic in ImpulseBuyNotifier: calculate decisionDate = addedAt + 30 days, set decision = pending, call repository.insert()
- [ ] T024 [US1] Display waiting items list in first tab of ImpulseBuyScreen using waitingItemsProvider (placeholder cards for now)
- [ ] T025 [US1] Handle empty state in waiting list tab: show empty icon + "لا توجد عناصر" message + "Add Item" button

**Checkpoint**: At this point, User Story 1 should be fully functional - user can add items and see them in waiting list

---

## Phase 4: User Story 2 - Visual Countdown Progress (Priority: P1)

**Goal**: User sees visual countdown with color-coded progress (purple → amber → green) at a glance

**Independent Test**: View items with different ages; verify countdown shows correct days with proper color (0-7 days purple, 8-20 amber, 21-30 green) and arc fills proportionally

### Implementation for User Story 2

- [ ] T026 [P] [US2] Create CountdownTimer stateful widget in `lib/features/impulse_buy/widgets/countdown_timer.dart` with Timer.periodic (5-minute updates) showing days remaining with circular arc progress
- [ ] T027 [US2] Implement getCountdownColor() method in CountdownTimer: return AppColors.primary if daysElapsed <= 7, AppColors.accent if <= 20, AppColors.success otherwise
- [ ] T028 [US2] Implement getProgressPercentage() method in CountdownTimer: return (daysElapsed / 30.0).clamp(0.0, 1.0)
- [ ] T029 [US2] Draw circular arc progress indicator in CountdownTimer using CustomPaint with color from getCountdownColor() and fill percentage from getProgressPercentage()
- [ ] T030 [P] [US2] Create ImpulseBuyCard widget in `lib/features/impulse_buy/widgets/impulse_buy_card.dart` displaying item name, price, url, and CountdownTimer
- [ ] T031 [US2] Add proper dispose() to CountdownTimer to cancel Timer when widget unmounts
- [ ] T032 [US2] Replace placeholder cards in ImpulseBuyScreen waiting list with ImpulseBuyCard for each item
- [ ] T033 [US2] Sort waiting list items by daysRemaining (least time first) in waitingItemsProvider
- [ ] T034 [US2] Add pull-to-refresh to waiting list tab to force countdown update

**Checkpoint**: At this point, User Stories 1 AND 2 should both work - user can add items and see countdown timers with proper colors

---

## Phase 5: User Story 3 - Make Purchase Decision (Priority: P2)

**Goal**: When 30 days expire, user decides to purchase (opens AddTransaction) or resist (triggers celebration)

**Independent Test**: Set item to 30 days ago, verify glowing border appears, tap "Buy" opens AddTransaction with pre-filled data, tap "Resist" shows celebration and moves to resisted tab

### Implementation for User Story 3

- [ ] T035 [P] [US3] Create DecisionPrompt widget in `lib/features/impulse_buy/widgets/decision_prompt.dart` with two buttons: "آه، اشتريها" and "لا، قاومت!"
- [ ] T036 [US3] Add animated glowing border to ImpulseBuyCard when daysRemaining <= 0: AnimatedContainer with purple border and BoxShadow with glow effect
- [ ] T037 [US3] Conditionally show DecisionPrompt in ImpulseBuyCard when daysRemaining <= 0 and decision == ImpulseDecision.pending
- [ ] T038 [US3] Implement makeBuyDecision() method in ImpulseBuyNotifier: update item decision = bought, decidedAt = now(), call repository.update()
- [ ] T039 [US3] Implement makeResistDecision() method in ImpulseBuyNotifier: update item decision = resisted, decidedAt = now(), call repository.update()
- [ ] T040 [US3] Wire up "Buy" button in DecisionPrompt to call makeBuyDecision() then navigate to AddTransaction screen with context.push('/add-transaction', extra: {'name': item.name, 'amount': item.estimatedPrice})
- [ ] T041 [US3] Wire up "Resist" button in DecisionPrompt to call makeResistDecision() (celebration animation will be added in US4)
- [ ] T042 [P] [US3] Create boughtItemsProvider in impulse_buy_provider.dart that filters items where decision == ImpulseDecision.bought
- [ ] T043 [P] [US3] Create resistedItemsProvider in impulse_buy_provider.dart that filters items where decision == ImpulseDecision.resisted
- [ ] T044 [US3] Update ImpulseBuyScreen bought tab to display items from boughtItemsProvider with purchase date and price
- [ ] T045 [US3] Update ImpulseBuyScreen resisted tab to display items from resistedItemsProvider with resistance date and price

**Checkpoint**: All decision-making flows work - items move to correct archive tab after buy/resist decision

---

## Phase 6: User Story 4 - Resistance Celebration (Priority: P3)

**Goal**: When user resists, show celebration animation (💪 emoji flying upward + confetti) for positive reinforcement

**Independent Test**: Trigger resist decision, verify 💪 emoji appears and flies upward with fade-out, confetti shows for 1.5 seconds, then item moves to resisted tab

### Implementation for User Story 4

- [ ] T046 [P] [US4] Create CelebrationOverlay stateful widget in `lib/features/impulse_buy/widgets/celebration_overlay.dart` with SingleTickerProviderStateMixin
- [ ] T047 [US4] Initialize AnimationController in CelebrationOverlay with 1500ms duration
- [ ] T048 [US4] Create fadeAnimation in CelebrationOverlay: Tween<double>(begin: 1.0, end: 0.0) with Curves.easeOut
- [ ] T049 [US4] Create slideAnimation in CelebrationOverlay: Tween<Offset>(begin: Offset.zero, end: Offset(0, -1.5)) with Curves.easeOut
- [ ] T050 [US4] Implement build() in CelebrationOverlay with Stack containing: FadeTransition for confetti overlay, SlideTransition + FadeTransition for 💪 emoji (fontSize: 72)
- [ ] T051 [US4] Add proper dispose() to CelebrationOverlay to dispose AnimationController
- [ ] T052 [US4] Show CelebrationOverlay in DecisionPrompt after makeResistDecision() using showDialog or Overlay.of(context).insert(), auto-dismiss after animation completes
- [ ] T053 [US4] Ensure item moves to resisted tab only after celebration completes (use animation.forward().then(() => ...))

**Checkpoint**: Resistance celebration animation plays correctly before item moves to archive

---

## Phase 7: User Story 5 - View Archived Decisions (Priority: P3)

**Goal**: User can view history of bought and resisted items to track impulse control progress

**Independent Test**: Make buy and resist decisions on different items, verify bought/resisted tabs show correct items with dates, resisted tab shows total savings

### Implementation for User Story 5

- [ ] T054 [P] [US5] Create totalSavingsProvider in impulse_buy_provider.dart: fold resistedItems where estimatedPrice != null to calculate sum
- [ ] T055 [US5] Display total savings at top of resisted tab in ImpulseBuyScreen: "إجمالي المدخرات: {totalSavings} ج.م" using totalSavingsProvider
- [ ] T056 [US5] Sort bought items by decidedAt desc (most recent first) in bought tab
- [ ] T057 [US5] Sort resisted items by decidedAt desc (most recent first) in resisted tab
- [ ] T058 [US5] Show empty state in bought tab if no bought items: icon + "لم تشتري أي عناصر بعد"
- [ ] T059 [US5] Show empty state in resisted tab if no resisted items: icon + "لم تقاوم أي عناصر بعد"
- [ ] T060 [US5] Format dates in archived items using Arabic date format from CLAUDE.md: "الثلاثاء، ٢٠ يناير ٢٠٢٥"

**Checkpoint**: All archive tabs show correct items with proper sorting and total savings calculation

---

## Phase 8: User Story 6 - Manage Waiting Items (Priority: P4)

**Goal**: User can edit or delete items still in the waiting period for flexibility

**Independent Test**: Add item, long-press to edit/delete, verify edit updates details without resetting countdown, verify delete removes item completely

### Implementation for User Story 6

- [ ] T061 [P] [US6] Add long-press gesture detector to ImpulseBuyCard in waiting list that shows bottom sheet with edit/delete options
- [ ] T062 [US6] Create edit mode for AddImpulseItemSheet: accept optional ImpulseBuyModel parameter, pre-fill form fields if provided
- [ ] T063 [US6] Wire up edit option to show AddImpulseItemSheet with item data, call updateItem() in provider on save
- [ ] T064 [US6] Implement updateItem() in ImpulseBuyNotifier: preserve addedAt and decisionDate, update other fields, call repository.update()
- [ ] T065 [US6] Create delete confirmation dialog showing "هل تريد حذف هذا العنصر؟" with cancel/confirm buttons
- [ ] T066 [US6] Wire up delete option to show confirmation dialog, call deleteItem() in provider on confirm
- [ ] T067 [US6] Implement deleteItem() in ImpulseBuyNotifier: call repository.softDelete() to set is_deleted = true, deleted_at = now()
- [ ] T068 [US6] Filter out deleted items in waitingItemsProvider, boughtItemsProvider, resistedItemsProvider: where is_deleted == false

**Checkpoint**: All user stories complete - full CRUD on impulse buy items with countdown, decisions, celebrations, and archives

---

## Phase 9: Polish & Cross-Cutting Concerns

**Purpose**: Improvements that affect multiple user stories and production readiness

- [ ] T069 [P] Create Supabase migration file in database migrations directory: `CREATE TABLE impulse_buys` with schema from data-model.md including CHECK constraint for decision_date
- [ ] T070 [P] Add indexes in migration: idx_impulse_buys_user_id, idx_impulse_buys_decision, idx_impulse_buys_deleted, idx_impulse_buys_decision_date
- [ ] T071 [P] Add RLS policies in migration: SELECT, INSERT, UPDATE, DELETE policies with auth.uid() = user_id check
- [ ] T072 [P] Add updated_at trigger in migration: CREATE TRIGGER update_impulse_buys_updated_at BEFORE UPDATE
- [ ] T073 Run Supabase migration to create impulse_buys table in database
- [ ] T074 [P] Add error handling in ImpulseBuyNotifier: wrap repository calls in try-catch, use developer.log() for errors, show user-facing snackbar messages
- [ ] T075 [P] Add loading states in ImpulseBuyScreen: show CircularProgressIndicator when impulseBuyProvider is loading
- [ ] T076 [P] Add error states in ImpulseBuyScreen: show error message with retry button when impulseBuyProvider has error
- [ ] T077 Verify offline-first behavior: add item in airplane mode, verify saves to Hive immediately, verify syncs to Supabase when back online
- [ ] T078 Verify countdown accuracy: test items added at different times, verify daysRemaining calculation matches manual calculation (±1 day tolerance)
- [ ] T079 Verify color transitions: test items at 5 days, 15 days, 25 days elapsed, verify purple/amber/green colors match spec
- [ ] T080 Verify celebration animation: trigger resist decision, verify 💪 emoji flies up and fades out, confetti shows for ~1.5 seconds
- [ ] T081 Performance test with 100+ items: add 100 items using test data, verify no lag when scrolling list or switching tabs
- [ ] T082 Run all quickstart.md test scenarios (Scenarios 1-10) and verify expected results
- [ ] T083 [P] Code cleanup: ensure all files < 300 lines, extract widgets if needed, add const constructors where possible
- [ ] T084 [P] Verify RTL layout: check all text flows right-to-left, tabs in correct order, buttons positioned correctly
- [ ] T085 [P] Verify Cairo font: check all Text widgets use Cairo font (no system font fallback)
- [ ] T086 Run flutter analyze on impulse_buy feature files, fix any linter warnings
- [ ] T087 Update CLAUDE.md "Active Technologies" section with ImpulseBuyItem entity and ImpulseDecision enum

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies - can start immediately
- **Foundational (Phase 2)**: Depends on Setup completion - BLOCKS all user stories
- **User Stories (Phase 3-8)**: All depend on Foundational phase completion
  - User stories can then proceed in parallel (if staffed)
  - Or sequentially in priority order (P1 → P1 → P2 → P3 → P3 → P4)
- **Polish (Phase 9)**: Depends on all desired user stories being complete

### User Story Dependencies

- **User Story 1 (P1)**: Can start after Foundational (Phase 2) - No dependencies on other stories
- **User Story 2 (P1)**: Depends on User Story 1 (needs ImpulseBuyCard to add countdown to)
- **User Story 3 (P2)**: Depends on User Story 2 (needs countdown display to trigger decision prompt)
- **User Story 4 (P3)**: Depends on User Story 3 (needs resist decision flow to trigger celebration)
- **User Story 5 (P3)**: Depends on User Story 3 (needs decision flows to populate archive tabs)
- **User Story 6 (P4)**: Depends on User Story 1 (needs basic CRUD to add edit/delete)

### Within Each User Story

- Models before services
- Services before UI components
- Core implementation before integration
- Story complete before moving to next priority

### Parallel Opportunities

**Setup Phase (Phase 1)**:
- T002, T003 can run in parallel (different files)

**Foundational Phase (Phase 2)**:
- T006, T007 can run in parallel (different files)
- T010, T011 can run in parallel (different files, both datasources)

**User Story 1**:
- T015, T016, T017 can run in parallel (state classes, notifier, providers)
- T018, T019 can run in parallel (both providers)

**User Story 2**:
- T026, T030 can run in parallel (countdown widget, card widget)

**User Story 3**:
- T035, T042, T043 can run in parallel (decision prompt widget, bought/resisted providers)

**User Story 4**:
- All animation setup tasks (T046-T051) can run sequentially as they build on each other

**User Story 5**:
- T054, T058, T059 can run in parallel (provider, empty states)

**User Story 6**:
- T061, T062 can run in parallel (gesture detector, edit mode)

**Polish Phase**:
- T069, T070, T071, T072 can run in parallel (all migration file additions)
- T074, T075, T076 can run in parallel (error handling, loading states, error states)
- T083, T084, T085 can run in parallel (cleanup, RTL check, font check)

---

## Parallel Example: User Story 1

```bash
# Launch providers in parallel:
Task: "Create ImpulseBuyState classes in lib/features/impulse_buy/providers/impulse_buy_state.dart"
Task: "Create ImpulseBuyNotifier AsyncNotifier in lib/features/impulse_buy/providers/impulse_buy_provider.dart"
Task: "Create impulseBuyProvider in same file"

# Then launch filtered providers in parallel:
Task: "Create filtered provider waitingItemsProvider"
Task: "Create AddImpulseItemSheet bottom sheet widget"
```

---

## Implementation Strategy

### MVP First (User Stories 1 & 2 Only)

1. Complete Phase 1: Setup (5 tasks, ~30 minutes)
2. Complete Phase 2: Foundational (9 tasks, ~2 hours) - CRITICAL BLOCKER
3. Complete Phase 3: User Story 1 (11 tasks, ~3 hours)
4. Complete Phase 4: User Story 2 (9 tasks, ~2 hours)
5. **STOP and VALIDATE**: Test adding items and seeing countdown timers
6. Deploy/demo if ready - this delivers core value proposition

**MVP Scope**: 34 tasks (T001-T034)
**Estimated Time**: ~8 hours
**Value Delivered**: Users can add impulse buy items and see 30-day countdown with color progress

### Incremental Delivery

1. Complete Setup + Foundational → Foundation ready (T001-T014, ~2.5 hours)
2. Add User Story 1 → Test independently → Deploy/Demo (T015-T025, ~3 hours) - Basic add item functionality
3. Add User Story 2 → Test independently → Deploy/Demo (T026-T034, ~2 hours) - Visual countdown added
4. Add User Story 3 → Test independently → Deploy/Demo (T035-T045, ~3 hours) - Decision making complete
5. Add User Story 4 → Test independently → Deploy/Demo (T046-T053, ~2 hours) - Celebration delight added
6. Add User Story 5 → Test independently → Deploy/Demo (T054-T060, ~1.5 hours) - Archive tracking added
7. Add User Story 6 → Test independently → Deploy/Demo (T061-T068, ~2 hours) - Full CRUD complete
8. Polish → Production ready (T069-T087, ~3 hours)

**Total**: 87 tasks, ~19 hours estimated

### Parallel Team Strategy

With 2 developers:

1. Together: Complete Setup + Foundational (Phase 1 + 2)
2. Once Foundational is done:
   - Developer A: User Stories 1 & 2 (add item + countdown)
   - Developer B: Data layer polish (migrations, error handling from Phase 9)
3. Together: User Stories 3 & 4 (decisions + celebration)
4. Parallel again:
   - Developer A: User Story 5 (archive views)
   - Developer B: User Story 6 (edit/delete)
5. Together: Final polish and testing

---

## Notes

- [P] tasks = different files, no dependencies - can run in parallel
- [Story] label maps task to specific user story for traceability
- Each user story should be independently completable and testable
- Commit after each task or logical group
- Stop at any checkpoint to validate story independently
- No test tasks included (not requested in specification)
- All file paths are absolute from repository root
- Follow offline-first pattern from constitution for all data operations
- Use Cairo font and RTL layout for all UI components
- All strings must be in AppStrings constants (no hardcoded Arabic)
- Soft delete only - never hard delete (set is_deleted = true)
- Calculate decision_date = addedAt + 30 days client-side before sync

---

**Total Tasks**: 87
**MVP Tasks (US1 + US2)**: 34
**Parallel Tasks**: 29 (33% can run in parallel)
**User Stories**: 6 (P1: 2 stories, P2: 1 story, P3: 2 stories, P4: 1 story)
**Estimated Total Time**: ~19 hours for complete implementation
**Suggested MVP**: Complete through User Story 2 for ~8 hours of work delivering core value

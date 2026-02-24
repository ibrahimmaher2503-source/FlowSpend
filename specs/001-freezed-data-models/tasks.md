# Tasks: Freezed Data Models

**Input**: Design documents from `/specs/001-freezed-data-models/`
**Prerequisites**: plan.md, spec.md, research.md, data-model.md, quickstart.md
**Tests**: Not explicitly requested — test tasks omitted.

**Organization**: Tasks grouped by user story. All field specs reference `data-model.md` as the single source of truth for exact fields, types, defaults, and JSON keys.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)
- Include exact file paths in descriptions

---

## Phase 1: Setup

**Purpose**: Configure build infrastructure for snake_case JSON key mapping

- [ ] T001 Create `build.yaml` at project root with json_serializable config: `field_rename: snake` and `explicit_to_json: true`. See research.md R-001 for exact content.

**Checkpoint**: build.yaml exists, ready for code generation after model updates.

---

## Phase 2: Foundational — All Enums (10 files)

**Purpose**: Update all 9 existing enums and create 1 new enum. MUST complete before any model tasks.

**Pattern for each existing enum** (see quickstart.md for template):
1. Add `unknown` as the last variant with `orElse` fallback in `fromJson()`
2. Add `unknown` case to `toArabicLabel()` → return `'غير معروف'`
3. Add `unknown` case to `color` getter → return `AppColors.textMuted`
4. Import `json_annotation` and add `@JsonValue` where Dart name differs from DB value

- [ ] T002 [P] Update `TransactionType` enum — add `unknown` variant in `lib/core/enums/transaction_type.dart`. Existing variants: expense, income, transfer. Add unknown as last. Update fromJson orElse to unknown. Add unknown case to toArabicLabel ('غير معروف') and color (AppColors.textMuted).

- [ ] T003 [P] Update `CategoryType` enum — add `unknown` variant in `lib/core/enums/category_type.dart`. Existing variants: expense, income. Add unknown as last. Update fromJson orElse to unknown. Add unknown case to toArabicLabel and color.

- [ ] T004 [P] Update `WalletType` enum — add `unknown` variant AND `@JsonValue('mobile_wallet')` on `mobileWallet` in `lib/core/enums/wallet_type.dart`. Import `package:json_annotation/json_annotation.dart`. Existing variants: cash, bank, mobileWallet. Add `@JsonValue('mobile_wallet')` before mobileWallet. Add unknown as last. Update fromJson orElse to unknown. Add unknown case to toArabicLabel and color.

- [ ] T005 [P] Update `MoodType` enum — add `unknown` variant in `lib/core/enums/mood_type.dart`. Existing variants: happy, normal, stressed, tired. Add unknown as last. Update fromJson orElse to unknown. Add unknown case to toArabicLabel and color.

- [ ] T006 [P] Update `TransactionSource` enum — add `unknown` variant in `lib/core/enums/transaction_source.dart`. Existing variants: manual, sms, voice, recurring, api, ocr. Add unknown as last. Update fromJson orElse to unknown. Add unknown case to toArabicLabel and color.

- [ ] T007 [P] Update `AssetType` enum — add `unknown` variant AND `@JsonValue('real_estate')` on `realEstate` in `lib/core/enums/asset_type.dart`. Import `package:json_annotation/json_annotation.dart`. Existing variants: hardware, gold, realEstate, other. Add `@JsonValue('real_estate')` before realEstate. Add unknown as last. Update fromJson orElse to unknown. Add unknown case to toArabicLabel and color.

- [ ] T008 [P] Update `BillingCycle` enum — add `unknown` variant in `lib/core/enums/billing_cycle.dart`. Existing variants: monthly, yearly. Add unknown as last. Update fromJson orElse to unknown. Add unknown case to toArabicLabel and color.

- [ ] T009 [P] Update `FrequencyType` enum — add `unknown` variant in `lib/core/enums/frequency_type.dart`. Existing variants: daily, weekly, monthly, yearly. Add unknown as last. Update fromJson orElse to unknown. Add unknown case to toArabicLabel and color.

- [ ] T010 [P] Update `ImpulseDecision` enum — add `unknown` variant in `lib/core/enums/impulse_decision.dart`. Existing variants: bought, resisted, pending. Add unknown as last. Update fromJson orElse to unknown. Add unknown case to toArabicLabel and color.

- [ ] T011 [P] Create NEW `InstallmentProvider` enum in `lib/core/enums/installment_provider.dart`. Variants: valu, aman, bank, other, unknown. Follow same pattern as other enums: import flutter/material.dart and AppColors. Add toJson(), fromJson() with unknown fallback, toArabicLabel() (valu→'ﭬاليو', aman→'أمان', bank→'بنك', other→'أخرى', unknown→'غير معروف'), color getter (valu→primary, aman→secondary, bank→primaryLight, other→textSecondary, unknown→textMuted).

**Checkpoint**: All 10 enums updated with `unknown` fallback. No model compilation yet (models still have old fields).

---

## Phase 3: User Story 2 — Profile Model (Priority: P1)

**Goal**: ProfileModel represents user financial identity and preferences

**Independent Test**: Create a profile with salary=15000, salaryDate=25, serialize to JSON, deserialize back, verify all 15 fields match.

- [ ] T012 [US2] Rewrite `ProfileModel` in `lib/data/models/profile_model.dart` to match data-model.md Section 1 exactly. Key changes from current: salary→double @Default(0) not nullable, salaryDate→int @Default(1) not nullable, monthlyLimit→double @Default(0) not nullable, financeScore→int @Default(0) not double, includeDepreciation→@Default(false) not true, add updatedAt DateTime? field. Total: 15 fields (id required, 14 with defaults/nullable). Keep fromJson + fromMap factories.

**Checkpoint**: ProfileModel matches DB `profiles` table exactly.

---

## Phase 4: User Story 3 — Wallet & Category Models (Priority: P1)

**Goal**: WalletModel and CategoryModel represent money containers and transaction classifications

**Independent Test**: Create wallet with nameAr="كاش", type=cash, balance=5000; create category with type=expense, monthlyBudget=2000. Serialize/deserialize both, verify Arabic text and enums round-trip.

- [ ] T013 [P] [US3] Rewrite `WalletModel` in `lib/data/models/wallet_model.dart` to match data-model.md Section 2. Key changes: add updatedAt DateTime? field. Import WalletType from enums. Total: 13 fields. Keep fromJson + fromMap factories.

- [ ] T014 [P] [US3] Rewrite `CategoryModel` in `lib/data/models/category_model.dart` to match data-model.md Section 3. Key changes: monthlyBudget→double @Default(0) not nullable (DB DEFAULT 0), add createdAt and updatedAt DateTime? fields. Import CategoryType from enums. Total: 12 fields. Keep fromJson + fromMap factories.

**Checkpoint**: Wallet and Category models match DB tables. These are referenced by most other models via FK string IDs.

---

## Phase 5: User Story 1 — Transaction Model (Priority: P1) MVP

**Goal**: TransactionModel is the core financial event entity with 6 FK relationships and rich metadata

**Independent Test**: Create a transaction with all 29 fields populated (including all FKs, location, mood, source, soft-delete fields). Serialize to JSON, deserialize back, verify 100% field fidelity.

- [ ] T015 [US1] Rewrite `TransactionModel` in `lib/data/models/transaction_model.dart` to match data-model.md Section 4. This is the LARGEST change. Remove: title, notes, isRecurring, location(single), attachments, tagIds, syncStatus. Add: toWalletId, description, note, projectTag, isReimbursable, reimbursedAt, reimbursedBy, subscriptionId, installmentId, savingsGoalId, receiptUrl, locationLat, locationLng, locationName, mood(MoodType?), rawSms, isDeleted, deletedAt, updatedAt. Import TransactionType, TransactionSource, MoodType from enums. walletId and categoryId are now String? (nullable due to ON DELETE SET NULL). Total: 29 fields. Keep fromJson + fromMap factories.

**Checkpoint**: TransactionModel matches DB `transactions` table. All 6 FK relationships as nullable String? fields. Soft-delete fields present.

---

## Phase 6: User Story 4 — Subscription & Installment Models (Priority: P2)

**Goal**: Track recurring service charges and structured payment plans

**Independent Test**: Create subscription with billingCycle=monthly, cost=199; create installment with paidInstallments=6/totalInstallments=12, provider=valu. Serialize/deserialize, verify enums and progress fields.

- [ ] T016 [P] [US4] Rewrite `SubscriptionModel` in `lib/data/models/subscription_model.dart` to match data-model.md Section 5. Remove: amount, nextDueDate, walletId, isAutoPay. Add: cost, nextRenewalDate(DateTime required), logoUrl, lastUsedDate, notes, createdAt, updatedAt. Import BillingCycle from enums. Total: 14 fields. Keep fromJson + fromMap factories.

- [ ] T017 [P] [US4] Rewrite `InstallmentModel` in `lib/data/models/installment_model.dart` to match data-model.md Section 6. Remove: monthlyAmount, nextDueDate, categoryId, isPaid. Add: monthlyInstallment, totalInstallments, paidInstallments(@Default(0)), endDate(DateTime required NOT NULL), dayOfMonth(@Default(1)), provider(InstallmentProvider @Default(InstallmentProvider.other)), reminderDays(@Default(3)), isCompleted, notes, createdAt, updatedAt. Import InstallmentProvider from enums. Total: 18 fields. Keep fromJson + fromMap factories.

**Checkpoint**: Subscription and Installment models match DB tables. InstallmentProvider enum integrated.

---

## Phase 7: User Story 5 — Asset, SavingsGoal & NetWorth Models (Priority: P2)

**Goal**: Track assets with depreciation, savings goals with progress, and computed net worth

**Independent Test**: Create hardware asset with purchasePrice=12000, lifespanMonths=48; savings goal with targetAmount=50000, currentAmount=25000; net worth snapshot. Verify all fields round-trip.

- [ ] T018 [P] [US5] Rewrite `AssetModel` in `lib/data/models/asset_model.dart` to match data-model.md Section 7. Remove: currentValue, originalValue, depreciationRate. Add: purchasePrice, lifespanMonths(@Default(0)), quantity(@Default(0) double for gold grams), currentMarketValue(@Default(0)), lastValueUpdate, notes, imageUrl, createdAt, updatedAt. Import AssetType from enums. Total: 14 fields. Keep fromJson + fromMap factories.

- [ ] T019 [P] [US5] Rewrite `SavingsGoalModel` in `lib/data/models/savings_goal_model.dart` to match data-model.md Section 8. Remove: categoryId, isAchieved. Add: nameAr, monthlyTarget(@Default(0)), imageUrl, isCompleted(@Default(false)), completedAt, autoContribute(@Default(false)), createdAt, updatedAt. Total: 16 fields. Keep fromJson + fromMap factories.

- [ ] T020 [P] [US5] Verify `NetWorthModel` in `lib/data/models/net_worth_model.dart` matches data-model.md Section 12. Should have exactly 5 fields: cashTotal, assetTotal, savingsTotal, remainingDebt, netWorth — all double @Default(0). No id, no userId, no timestamps. Confirm fromJson + fromMap factories present. Fix if any field names or types differ.

**Checkpoint**: Asset depreciation fields correct (lifespanMonths not depreciationRate). Savings goal has visual + auto-contribute fields. NetWorth is a clean view DTO.

---

## Phase 8: User Story 7 — Recurring Transaction Model (Priority: P2)

**Goal**: Define rules that generate transactions on a schedule

**Independent Test**: Create recurring rule with frequency=monthly, dayOfMonth=1, autoAdd=true, nextDate set. Serialize/deserialize, verify scheduling fields intact.

- [ ] T021 [US7] Rewrite `RecurringTransactionModel` in `lib/data/models/recurring_transaction_model.dart` to match data-model.md Section 9. Remove: transactionType, title. Add: type(TransactionType), description, dayOfMonth(int?), nextDate(DateTime required NOT NULL), lastRunDate, autoAdd(@Default(false)), createdAt, updatedAt. walletId and categoryId are String? (nullable). Import TransactionType, FrequencyType from enums. Total: 15 fields. Keep fromJson + fromMap factories.

**Checkpoint**: RecurringTransactionModel matches DB. nextDate is required (NOT NULL in DB).

---

## Phase 9: User Story 6 — Shopping & Impulse Buy Models (Priority: P3)

**Goal**: Track planned purchases and 30-day impulse buy waiting list

**Independent Test**: Create shopping item with estimatedPrice=500, then mark purchased with actualPrice=450; create impulse buy with addedAt, verify decisionDate logic. Serialize/deserialize both.

- [ ] T022 [P] [US6] Rewrite `ShoppingItemModel` in `lib/data/models/shopping_item_model.dart` to match data-model.md Section 10. Remove: expectedPrice. Add: estimatedPrice(double?), actualPrice(double?), projectTag, purchasedAt, walletId, notes. No updatedAt (DB doesn't have it). Total: 13 fields. Keep fromJson + fromMap factories.

- [ ] T023 [P] [US6] Rewrite `ImpulseBuyModel` in `lib/data/models/impulse_buy_model.dart` to match data-model.md Section 11. Remove: amount, date, actualPurchaseDate, notes. Add: estimatedPrice(double?), url, imageUrl, reason, addedAt(DateTime required), decisionDate(DateTime?), decidedAt. No updatedAt (DB doesn't have it). Import ImpulseDecision from enums. Total: 12 fields. Keep fromJson + fromMap factories.

**Checkpoint**: Shopping and Impulse models match DB. Both lack updatedAt (intentional — these tables don't have it).

---

## Phase 10: Polish & Cross-Cutting Concerns

**Purpose**: Code generation, verification, and cleanup

- [ ] T024 Delete all existing `.freezed.dart` and `.g.dart` files in `lib/data/models/` to ensure clean regeneration (old generated code may have stale fields). Use: `find lib/data/models -name "*.freezed.dart" -o -name "*.g.dart" | xargs rm -f` (or equivalent).

- [ ] T025 Run `dart run build_runner build --delete-conflicting-outputs` from project root to regenerate all Freezed and json_serializable code for all 12 models.

- [ ] T026 Run `flutter analyze` and fix any errors. Common issues: missing imports, type mismatches between model fields and enum types, unused imports from removed fields.

- [ ] T027 Spot-check generated `.g.dart` files to verify: (a) JSON keys use snake_case (e.g., `'user_id'` not `'userId'`), (b) enum maps include `unknown` variant, (c) `@JsonValue('mobile_wallet')` and `@JsonValue('real_estate')` produce correct enum map entries.

**Checkpoint**: All 12 models compile, all generated code uses snake_case keys, flutter analyze passes with zero errors.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Phase 1 (Setup)**: No dependencies — start immediately
- **Phase 2 (Enums)**: Depends on Phase 1 — BLOCKS all model phases
- **Phases 3-9 (Models)**: All depend on Phase 2 (enums must exist). Models are independent of each other (FK fields are String IDs, no cross-model imports).
- **Phase 10 (Polish)**: Depends on ALL model phases (3-9) — code generation runs once after all source files are written.

### User Story Dependencies

- **US2 — ProfileModel (P1)**: No deps on other stories
- **US3 — Wallet + Category (P1)**: No deps on other stories
- **US1 — Transaction (P1)**: No code deps (FKs are strings), but logically depends on US2+US3 entities existing
- **US4 — Subscription + Installment (P2)**: No deps on other stories
- **US5 — Asset + SavingsGoal + NetWorth (P2)**: No deps on other stories
- **US7 — Recurring (P2)**: No deps on other stories
- **US6 — Shopping + Impulse (P3)**: No deps on other stories

**All model phases (3-9) can execute in parallel** after Phase 2 completes. They modify different files with no cross-imports.

### Within Each User Story

Models only — no services, endpoints, or tests in this feature. Each task is a single file rewrite.

### Parallel Opportunities

After Phase 2, **ALL model tasks (T012-T023) can run in parallel** since each modifies a different file and models don't import each other.

---

## Parallel Example: Maximum Parallelism

```
# After Phase 2 (all enums done), launch ALL model tasks at once:

# US2 (P1):
Task T012: "Rewrite ProfileModel in lib/data/models/profile_model.dart"

# US3 (P1) — 2 parallel:
Task T013: "Rewrite WalletModel in lib/data/models/wallet_model.dart"
Task T014: "Rewrite CategoryModel in lib/data/models/category_model.dart"

# US1 (P1):
Task T015: "Rewrite TransactionModel in lib/data/models/transaction_model.dart"

# US4 (P2) — 2 parallel:
Task T016: "Rewrite SubscriptionModel in lib/data/models/subscription_model.dart"
Task T017: "Rewrite InstallmentModel in lib/data/models/installment_model.dart"

# US5 (P2) — 3 parallel:
Task T018: "Rewrite AssetModel in lib/data/models/asset_model.dart"
Task T019: "Rewrite SavingsGoalModel in lib/data/models/savings_goal_model.dart"
Task T020: "Verify NetWorthModel in lib/data/models/net_worth_model.dart"

# US7 (P2):
Task T021: "Rewrite RecurringTransactionModel in lib/data/models/recurring_transaction_model.dart"

# US6 (P3) — 2 parallel:
Task T022: "Rewrite ShoppingItemModel in lib/data/models/shopping_item_model.dart"
Task T023: "Rewrite ImpulseBuyModel in lib/data/models/impulse_buy_model.dart"
```

All 12 model tasks run simultaneously. Then Phase 10 (code gen + verify) runs once.

---

## Implementation Strategy

### MVP First (P1 Stories Only)

1. Complete Phase 1: Setup (build.yaml)
2. Complete Phase 2: All 10 enums
3. Complete Phases 3-5: ProfileModel, WalletModel, CategoryModel, TransactionModel
4. Run Phase 10: Code gen + verify
5. **STOP and VALIDATE**: All P1 models compile and serialize correctly
6. P1 entities cover: user identity, wallets, categories, and all transactions

### Incremental Delivery

1. Setup + Enums → Foundation ready
2. Add P1 models (Profile, Wallet, Category, Transaction) → Core data layer
3. Add P2 models (Subscription, Installment, Asset, SavingsGoal, NetWorth, Recurring) → Full financial tracking
4. Add P3 models (Shopping, Impulse) → Behavioral finance features
5. Each increment is independently usable by downstream repository/service layers

### Suggested MVP Scope

**Phase 1 + Phase 2 + Phase 3 + Phase 4 + Phase 5 + Phase 10** = 19 tasks
This delivers all P1 entities (Profile, Wallet, Category, Transaction) with working code generation and verification. These 4 models are sufficient for the core transaction recording flow.

---

## Summary

| Metric | Value |
|--------|-------|
| Total tasks | 27 |
| Setup tasks | 1 |
| Enum tasks (Foundational) | 10 |
| Model tasks (US1-US7) | 12 |
| Polish tasks | 4 |
| Tasks per US1 (Transaction) | 1 |
| Tasks per US2 (Profile) | 1 |
| Tasks per US3 (Wallet+Category) | 2 |
| Tasks per US4 (Subscription+Installment) | 2 |
| Tasks per US5 (Asset+SavingsGoal+NetWorth) | 3 |
| Tasks per US6 (Shopping+Impulse) | 2 |
| Tasks per US7 (Recurring) | 1 |
| Max parallel tasks | 12 (all models after enums) |
| MVP scope (P1 only) | 19 tasks |

---

## Notes

- [P] tasks = different files, no dependencies
- [Story] label maps task to specific user story for traceability
- Each model task references `data-model.md` for exact field specifications
- All models follow the same Freezed pattern: `@freezed`, `fromJson`, `fromMap`, `copyWith`
- Code generation (T025) MUST run after ALL model source files are updated — do not run incrementally
- The `@JsonValue` annotations on WalletType.mobileWallet and AssetType.realEstate are critical for DB enum value matching

# Tasks: Remote Datasources

**Input**: Design documents from `/specs/004-remote-datasources/`
**Prerequisites**: plan.md (required), spec.md (required), research.md, data-model.md, quickstart.md

**Tests**: Not requested in this feature specification — omitted.

**Organization**: Tasks are grouped by user story. All datasource files within a phase are independent (different files, no cross-dependencies) and can run in parallel.

## Phase 1: Setup (Priority: P0)

**Purpose**: Create directory structure for remote datasources

- [x] T001 Create directory `lib/data/datasources/remote/`

**Checkpoint**: Directory exists and is ready for datasource files.

---

## Phase 2: User Story 1 — Core Financial Data Access (Priority: P1)

**Goal**: Provide backend access for transactions (with filters, soft-delete, views), wallets (CRUD), and categories (CRUD)

**Independent Test**: Import each datasource, instantiate with a SupabaseClient, verify all methods exist with correct signatures. Run `flutter analyze` on the 3 files — zero errors.

### Implementation

- [x] T002 [P] [US1] Create `WalletRemoteDs` in `lib/data/datasources/remote/wallet_remote_ds.dart`
  - Constructor takes `SupabaseClient`
  - Table: `wallets`
  - Methods: getAll(userId) ordered by sort_order, getById(id), insert(WalletModel) with select-after-insert, update(WalletModel) with select-after-update, delete(id) hard delete
  - All queries scope to user_id
  - Import: `supabase_flutter`, `../../models/wallet_model.dart`

- [x] T003 [P] [US1] Create `CategoryRemoteDs` in `lib/data/datasources/remote/category_remote_ds.dart`
  - Constructor takes `SupabaseClient`
  - Table: `categories`
  - Methods: getAll(userId) ordered by sort_order, getById(id), insert(CategoryModel) with select-after-insert, update(CategoryModel) with select-after-update, delete(id) hard delete
  - All queries scope to user_id
  - Import: `supabase_flutter`, `../../models/category_model.dart`

- [x] T004 [P] [US1] Create `TransactionRemoteDs` in `lib/data/datasources/remote/transaction_remote_ds.dart`
  - Constructor takes `SupabaseClient`
  - Table: `transactions`
  - Methods:
    - getAll(userId, {dateFrom?, dateTo?, categoryId?, type?, projectTag?}) — joins `*, categories(*), wallets(*)`, filters `is_deleted=false`, conditional filters via optional params, orders by date desc
    - getById(id) — `.single()`
    - insert(TransactionModel) — select-after-insert, remove id from payload
    - update(TransactionModel) — select-after-update
    - softDelete(id) — `.update({'is_deleted': true, 'deleted_at': now})` (NOT hard delete)
    - getMonthlySummary(userId, month) — queries `v_monthly_summary` view, returns `Map<String, dynamic>`
    - getCategorySpending(userId, month) — queries `v_category_spending_current_month` view, returns `List<Map<String, dynamic>>`
  - Import: `supabase_flutter`, `../../models/transaction_model.dart`

**Checkpoint**: 3 datasource files created. Transactions support filtering, soft-delete, and view queries. Wallets and categories support standard CRUD.

---

## Phase 3: User Story 2 — User Profile & Financial Planning Access (Priority: P1)

**Goal**: Provide backend access for profile (get/update/score), subscriptions (CRUD + upcoming), installments (CRUD + active), and savings goals (CRUD + contribute)

**Independent Test**: Import each datasource, verify method signatures. Run `flutter analyze` on the 4 files — zero errors.

### Implementation

- [x] T005 [P] [US2] Create `ProfileRemoteDs` in `lib/data/datasources/remote/profile_remote_ds.dart`
  - Constructor takes `SupabaseClient`
  - Table: `profiles`
  - Methods: get(userId) using `.eq('id', userId).single()` (profile.id IS auth user ID — no user_id column), update(ProfileModel) with select-after-update matching by id, updateFinanceScore(userId, score) updates only finance_score column
  - Import: `supabase_flutter`, `../../models/profile_model.dart`

- [x] T006 [P] [US2] Create `SubscriptionRemoteDs` in `lib/data/datasources/remote/subscription_remote_ds.dart`
  - Constructor takes `SupabaseClient`
  - Table: `subscriptions`
  - Methods: getAll(userId) ordered by next_renewal_date, getById(id), insert(SubscriptionModel) select-after-insert, update(SubscriptionModel) select-after-update, delete(id) hard delete, getUpcoming(userId, days) filters is_active=true AND next_renewal_date <= now+days ordered by next_renewal_date
  - All queries scope to user_id
  - Import: `supabase_flutter`, `../../models/subscription_model.dart`

- [x] T007 [P] [US2] Create `InstallmentRemoteDs` in `lib/data/datasources/remote/installment_remote_ds.dart`
  - Constructor takes `SupabaseClient`
  - Table: `installments`
  - Methods: getAll(userId) ordered by end_date, getById(id), insert(InstallmentModel) select-after-insert, update(InstallmentModel) select-after-update, delete(id) hard delete, getActive(userId) filters is_completed=false ordered by end_date
  - All queries scope to user_id
  - Import: `supabase_flutter`, `../../models/installment_model.dart`

- [x] T008 [P] [US2] Create `SavingsGoalRemoteDs` in `lib/data/datasources/remote/savings_goal_remote_ds.dart`
  - Constructor takes `SupabaseClient`
  - Table: `savings_goals`
  - Methods: getAll(userId) ordered by created_at desc, getById(id), insert(SavingsGoalModel) select-after-insert, update(SavingsGoalModel) select-after-update, delete(id) hard delete, contribute(id, amount) fetches current goal, adds amount to currentAmount, updates and returns via select-after-update
  - All queries scope to user_id
  - Import: `supabase_flutter`, `../../models/savings_goal_model.dart`

**Checkpoint**: 4 datasource files created. Profile uses `eq('id', userId)`. Subscriptions filter upcoming by days. Installments filter active by is_completed. Savings goals support contribute with fetch+increment+update.

---

## Phase 4: User Story 3 — Asset Tracking & Lifestyle Features Access (Priority: P2)

**Goal**: Provide backend access for assets (CRUD + market value), recurring transactions (CRUD), shopping list (CRUD + markPurchased), and impulse buys (CRUD + decide)

**Independent Test**: Import each datasource, verify method signatures. Run `flutter analyze` on the 4 files — zero errors.

### Implementation

- [x] T009 [P] [US3] Create `AssetRemoteDs` in `lib/data/datasources/remote/asset_remote_ds.dart`
  - Constructor takes `SupabaseClient`
  - Table: `assets`
  - Methods: getAll(userId) ordered by created_at desc, getById(id), insert(AssetModel) select-after-insert, update(AssetModel) select-after-update, delete(id) hard delete, updateMarketValue(id, value) updates current_market_value and sets last_value_update to now
  - All queries scope to user_id
  - Import: `supabase_flutter`, `../../models/asset_model.dart`

- [x] T010 [P] [US3] Create `RecurringRemoteDs` in `lib/data/datasources/remote/recurring_remote_ds.dart`
  - Constructor takes `SupabaseClient`
  - Table: `recurring_transactions`
  - Methods: getAll(userId) ordered by next_date, getById(id), insert(RecurringTransactionModel) select-after-insert, update(RecurringTransactionModel) select-after-update, delete(id) hard delete
  - All queries scope to user_id
  - Import: `supabase_flutter`, `../../models/recurring_transaction_model.dart`

- [x] T011 [P] [US3] Create `ShoppingListRemoteDs` in `lib/data/datasources/remote/shopping_list_remote_ds.dart`
  - Constructor takes `SupabaseClient`
  - Table: `shopping_list` (NOT shopping_items — table name differs from model name)
  - Methods: getAll(userId) ordered by priority desc then created_at desc, getById(id), insert(ShoppingItemModel) select-after-insert, update(ShoppingItemModel) select-after-update, delete(id) hard delete, markPurchased(id, actualPrice) sets is_purchased=true, actual_price, purchased_at=now, returns updated model via select-after-update
  - All queries scope to user_id
  - Import: `supabase_flutter`, `../../models/shopping_item_model.dart`

- [x] T012 [P] [US3] Create `ImpulseBuyRemoteDs` in `lib/data/datasources/remote/impulse_buy_remote_ds.dart`
  - Constructor takes `SupabaseClient`
  - Table: `impulse_buys`
  - Methods: getAll(userId) ordered by added_at desc, getById(id), insert(ImpulseBuyModel) select-after-insert, update(ImpulseBuyModel) select-after-update, delete(id) hard delete, decide(id, ImpulseDecision) sets decision and decided_at=now, returns updated model via select-after-update
  - All queries scope to user_id
  - Import: `supabase_flutter`, `../../models/impulse_buy_model.dart`, `../../../core/enums/impulse_decision.dart`

**Checkpoint**: 4 datasource files created. Assets support market value updates. Shopping list uses table `shopping_list`. Impulse buys support decision recording.

---

## Phase 5: Verification

**Purpose**: Confirm all 11 datasources compile and meet cross-cutting requirements

- [x] T013 Verify all remote datasources
  - Run `flutter analyze lib/data/datasources/remote/` — zero errors
  - Confirm all 11 files exist in `lib/data/datasources/remote/`
  - Confirm every class constructor takes `SupabaseClient`
  - Confirm all insert methods use `.select().single()` (select-after-insert)
  - Confirm transaction_remote_ds uses softDelete (not hard delete)
  - Confirm transaction getAll joins `categories(*)` and `wallets(*)`
  - Confirm profile uses `.eq('id', userId)` not `.eq('user_id', userId)`
  - Confirm shopping_list_remote_ds uses table name `shopping_list`
  - Confirm no service_role key usage in any file
  - Confirm no `print()` statements

**Checkpoint**: Zero analysis errors, all cross-cutting requirements met. Feature complete.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Phase 1 (Setup)**: No dependencies — can start immediately
- **Phase 2 (US1)**: Depends on Phase 1 (directory exists)
- **Phase 3 (US2)**: Depends on Phase 1 only — can run in parallel with Phase 2
- **Phase 4 (US3)**: Depends on Phase 1 only — can run in parallel with Phases 2-3
- **Phase 5 (Verification)**: Depends on all implementation phases (2-4)

### User Story Dependencies

- **US1 (P1)**: No dependencies on other stories
- **US2 (P1)**: No dependencies on other stories
- **US3 (P2)**: No dependencies on other stories
- All 3 stories can run in parallel after Phase 1

### Task Count

| Phase | Tasks | Parallel |
|-------|-------|----------|
| Setup | 1 | — |
| US1 (Core Financial) | 3 | 3 |
| US2 (Profile & Planning) | 4 | 4 |
| US3 (Assets & Lifestyle) | 4 | 4 |
| Verification | 1 | — |
| **Total** | **13** | **11** |

---

## Parallel Example: All User Stories

```bash
# After T001 (directory created), ALL 11 datasource tasks can run in parallel:

# US1 batch:
Task T002: "WalletRemoteDs in wallet_remote_ds.dart"
Task T003: "CategoryRemoteDs in category_remote_ds.dart"
Task T004: "TransactionRemoteDs in transaction_remote_ds.dart"

# US2 batch (can run simultaneously with US1):
Task T005: "ProfileRemoteDs in profile_remote_ds.dart"
Task T006: "SubscriptionRemoteDs in subscription_remote_ds.dart"
Task T007: "InstallmentRemoteDs in installment_remote_ds.dart"
Task T008: "SavingsGoalRemoteDs in savings_goal_remote_ds.dart"

# US3 batch (can run simultaneously with US1+US2):
Task T009: "AssetRemoteDs in asset_remote_ds.dart"
Task T010: "RecurringRemoteDs in recurring_remote_ds.dart"
Task T011: "ShoppingListRemoteDs in shopping_list_remote_ds.dart"
Task T012: "ImpulseBuyRemoteDs in impulse_buy_remote_ds.dart"
```

---

## Implementation Strategy

### MVP First (US1 Only)

1. Complete Phase 1: Setup (T001)
2. Complete Phase 2: US1 — transaction, wallet, category (T002-T004)
3. **STOP and VALIDATE**: `flutter analyze` on 3 files
4. Dashboard and transaction screens can now sync to backend

### Full Delivery

1. T001 → create directory
2. T002-T012 → all 11 datasources in parallel (or grouped by story)
3. T013 → verify all

---

## Notes

- All 11 datasource files are independent — no file imports another datasource
- The `hide AuthException` import pattern from `supabase_client.dart` is NOT needed here — datasources import `supabase_flutter` directly without conflicting with `app_exception.dart`
- Table name gotcha: `ShoppingItemModel` maps to table `shopping_list` (not `shopping_items`)
- Profile gotcha: uses `eq('id', userId)` because profile.id IS the auth user UUID
- Transaction is the only entity with soft-delete; all others use hard delete
- Datasources throw raw Supabase exceptions — error wrapping is the repository layer's job

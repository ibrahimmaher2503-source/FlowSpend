# Feature Specification: Remote Datasources

**Feature Branch**: `004-remote-datasources`
**Created**: 2026-02-23
**Status**: Draft
**Input**: User description: "Remote datasources — Create one datasource per feature for Supabase backend access"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Core Financial Data Access (Priority: P1)

The system provides backend access for the three core financial entities: transactions, wallets, and categories. A repository layer can read, create, update, and soft-delete transactions with rich filtering (by date range, category, type, project tag). Wallets support standard CRUD. Categories support standard CRUD. Transaction-specific aggregations (monthly summary, category spending) are available through dedicated query methods.

**Why this priority**: Transactions, wallets, and categories are the foundation of every screen in the app. Without remote access to these three entities, no feature can sync data to or from the backend.

**Independent Test**: Create a transaction via the datasource, retrieve it with filters, verify the returned model matches. Query monthly summary and category spending, verify aggregated results return.

**Acceptance Scenarios**:

1. **Given** an authenticated user, **When** the transaction datasource fetches all transactions with a date range filter, **Then** only transactions within that range belonging to the current user are returned as typed model objects
2. **Given** an authenticated user, **When** a new transaction is inserted via the datasource, **Then** the backend returns the created record with a server-assigned timestamp and the local model is populated
3. **Given** an authenticated user, **When** a transaction is soft-deleted, **Then** the record's deleted flag is set and the record is no longer returned by default queries
4. **Given** an authenticated user, **When** wallet CRUD operations are performed, **Then** all operations correctly create, read, update, and list wallets scoped to the user
5. **Given** an authenticated user, **When** category CRUD operations are performed, **Then** all operations correctly create, read, update, and list categories scoped to the user

---

### User Story 2 - User Profile & Financial Planning Access (Priority: P1)

The system provides backend access for user profile, subscriptions, installments, and savings goals. The profile datasource supports fetching and updating user settings and finance score. Subscriptions support CRUD plus querying upcoming renewals within a given number of days. Installments support CRUD plus filtering active (incomplete) installments. Savings goals support CRUD plus a contribution operation that increments the saved amount.

**Why this priority**: Profile, subscriptions, installments, and savings goals power the dashboard, manage screen, and budget tracking. They are equally critical to the core financial data for a complete user experience.

**Independent Test**: Fetch a user profile, update the finance score, verify the updated value persists. Create a subscription, query upcoming subscriptions within 7 days, verify filtering works.

**Acceptance Scenarios**:

1. **Given** an authenticated user, **When** the profile datasource fetches the profile, **Then** the user's settings and financial metrics are returned as a typed model
2. **Given** an authenticated user, **When** the finance score is updated, **Then** the new score is persisted and returned
3. **Given** an authenticated user with subscriptions, **When** upcoming subscriptions within N days are queried, **Then** only subscriptions with renewal dates within that window are returned
4. **Given** an authenticated user with installments, **When** active installments are queried, **Then** only non-completed installments are returned
5. **Given** an authenticated user with a savings goal, **When** a contribution is made, **Then** the goal's current amount increases by the contributed value

---

### User Story 3 - Asset Tracking & Lifestyle Features Access (Priority: P2)

The system provides backend access for assets, recurring transactions, shopping list items, and impulse buys. Assets support CRUD plus market value updates. Recurring transactions support standard CRUD. Shopping list items support CRUD plus marking as purchased with an actual price. Impulse buys support CRUD plus recording a decision (bought, resisted, or still pending).

**Why this priority**: These features extend the core financial management with lifestyle and planning tools. They are important but not blocking for the initial dashboard and transaction flow.

**Independent Test**: Create an asset, update its market value, verify the new value persists. Create a shopping item, mark it as purchased with an actual price, verify state changes.

**Acceptance Scenarios**:

1. **Given** an authenticated user, **When** an asset's market value is updated, **Then** the new value and update timestamp are persisted
2. **Given** an authenticated user, **When** recurring transactions are listed, **Then** all active recurring rules belonging to the user are returned
3. **Given** an authenticated user with a shopping list item, **When** the item is marked as purchased with an actual price, **Then** the item's purchased state, actual price, and purchase timestamp are updated
4. **Given** an authenticated user with an impulse buy item, **When** a decision is recorded, **Then** the decision and decision timestamp are persisted

---

### Edge Cases

- What happens when a datasource method is called without an authenticated user? The underlying Supabase client throws an authentication error (enforced by RLS policies and the `currentUserId` getter).
- What happens when a record being updated or deleted does not exist? The datasource returns an empty result; the caller (repository) decides how to handle it.
- What happens when a network request fails mid-operation? The datasource throws a network-level exception; the caller (repository) catches it and queues the operation for offline sync.
- What happens when the backend returns data that doesn't match the expected model schema? The Freezed `fromJson` factory throws a deserialization error; the caller handles it as a parse failure.
- What happens when filters produce zero results? The datasource returns an empty list, not null.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST provide a transaction remote datasource with methods: getAll (with optional filters for userId, dateFrom, dateTo, categoryId, type, projectTag), getById, insert, update, softDelete, getMonthlySummary, and getCategorySpending
- **FR-002**: System MUST provide a wallet remote datasource with methods: getAll, getById, insert, update, and delete
- **FR-003**: System MUST provide a category remote datasource with methods: getAll, getById, insert, update, and delete
- **FR-004**: System MUST provide a profile remote datasource with methods: get (single profile for user), update, and updateFinanceScore
- **FR-005**: System MUST provide a subscription remote datasource with methods: getAll, getById, insert, update, delete, and getUpcoming (filtered by days until renewal)
- **FR-006**: System MUST provide an installment remote datasource with methods: getAll, getById, insert, update, delete, and getActive (only non-completed installments)
- **FR-007**: System MUST provide an asset remote datasource with methods: getAll, getById, insert, update, delete, and updateMarketValue
- **FR-008**: System MUST provide a savings goal remote datasource with methods: getAll, getById, insert, update, delete, and contribute (increment current amount by a given value)
- **FR-009**: System MUST provide a recurring transaction remote datasource with methods: getAll, getById, insert, update, and delete
- **FR-010**: System MUST provide a shopping list remote datasource with methods: getAll, getById, insert, update, delete, and markPurchased (set actual price and purchase timestamp)
- **FR-011**: System MUST provide an impulse buy remote datasource with methods: getAll, getById, insert, update, delete, and decide (record the user's decision)
- **FR-012**: All datasource methods MUST scope queries to the authenticated user via user ID, enforcing Row Level Security
- **FR-013**: All insert operations MUST return the created record (using select-after-insert) so the caller receives server-generated fields (timestamps, defaults)
- **FR-014**: All datasource classes MUST accept the Supabase client as a constructor dependency for testability
- **FR-015**: Transaction soft-delete MUST set the deleted flag and deletion timestamp rather than removing the record
- **FR-016**: All datasource methods that return lists MUST return an empty list (not null) when no records match
- **FR-017**: Transaction getAll MUST support joining related category and wallet data when fetching
- **FR-018**: getMonthlySummary and getCategorySpending MUST query the corresponding database views (v_monthly_summary and v_category_spending_current_month)

### Key Entities

- **Remote Datasource**: One class per domain entity, encapsulating all Supabase queries for that entity. Each class receives a SupabaseClient and exposes typed methods returning Freezed model objects.
- **Existing Freezed Models**: TransactionModel, WalletModel, CategoryModel, ProfileModel, SubscriptionModel, InstallmentModel, AssetModel, SavingsGoalModel, RecurringTransactionModel, ShoppingItemModel, ImpulseBuyModel, NetWorthModel — all already defined in `lib/data/models/`.
- **Database Views**: v_monthly_summary, v_category_spending_current_month, v_net_worth, v_upcoming_bills — pre-computed aggregations available for querying.

### Assumptions

- The Supabase database schema (tables, views, RLS policies, triggers) is already deployed and operational.
- All Freezed models with `fromJson`/`toJson` are already generated and use snake_case keys matching the database column names.
- The `supabase_client.dart` module (feature 003) provides the `currentUserId` getter and `supabaseClientProvider` for dependency injection.
- Recurring transactions use the table name `recurring_transactions` in the database.
- The `contribute` method on savings goals creates a transaction record (handled by the repository layer, not the datasource); the datasource method directly updates the goal's current amount via an RPC call or direct update.
- Error handling (wrapping Supabase exceptions into app-level exceptions) is the responsibility of the repository layer, not the datasource layer. Datasources throw raw Supabase/PostgreSQL exceptions.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All 11 remote datasource files compile with zero static analysis errors
- **SC-002**: Every datasource method correctly scopes queries to the authenticated user — no method can access another user's data
- **SC-003**: Insert operations return the complete created record including server-generated fields
- **SC-004**: Transaction queries support all specified filter combinations (date range, category, type, project tag) independently and in combination
- **SC-005**: Specialized query methods (getUpcoming, getActive, getMonthlySummary, getCategorySpending, markPurchased, decide, contribute, updateMarketValue) return correctly filtered or mutated data
- **SC-006**: All list-returning methods return an empty list when no records match, never null

# Feature Specification: Freezed Data Models

**Feature Branch**: `001-freezed-data-models`
**Created**: 2026-02-23
**Status**: Draft
**Input**: User description: "Create all Freezed data models for FlowSpend including ProfileModel, WalletModel, CategoryModel, TransactionModel, SubscriptionModel, InstallmentModel, AssetModel, SavingsGoalModel, RecurringTransactionModel, ShoppingItemModel, ImpulseBuyModel, and NetWorthModel"

## Clarifications

### Session 2026-02-23

- Q: How should the system handle enum values from the backend that don't match any known enum variant? → A: Each enum includes an `unknown` fallback variant; unrecognized values deserialize to `unknown` rather than throwing errors.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Record and retrieve financial transactions (Priority: P1)

A user records an expense, income, or transfer. The system stores the
transaction with all relevant metadata (wallet, category, location,
mood, receipt, project tag, reimbursability) and retrieves it later for
display on dashboards, lists, and analytics screens.

**Why this priority**: Transactions are the core data entity. Every other
feature (budgets, analytics, subscriptions, installments, savings goals)
depends on a complete, accurate transaction record.

**Independent Test**: Create a transaction with all fields populated,
serialize it, deserialize it, and verify every field round-trips without
data loss.

**Acceptance Scenarios**:

1. **Given** a transaction with all 28 fields populated, **When** the
   system serializes it to JSON and deserializes it back, **Then** every
   field matches the original values exactly.
2. **Given** a transaction linked to a wallet, category, subscription,
   installment, recurring rule, and savings goal, **When** the system
   reads it, **Then** all foreign-key references are preserved.
3. **Given** a soft-deleted transaction, **When** the system reads it,
   **Then** `isDeleted` is true and `deletedAt` contains the deletion
   timestamp.
4. **Given** a transfer transaction, **When** the system reads it,
   **Then** both `walletId` (source) and `toWalletId` (destination) are
   present.

---

### User Story 2 - Manage user profile and financial identity (Priority: P1)

A user sets up their profile during onboarding (salary, salary date,
first goal) and the system tracks their finance score, streak days,
privacy preferences, and depreciation settings throughout the app
lifecycle.

**Why this priority**: The profile drives onboarding flow, salary-based
budget calculations, streak gamification, and privacy mode — all
foundational to the user experience.

**Independent Test**: Create a profile with all fields, serialize and
deserialize it, verify salary, streak, finance score, and boolean
preferences round-trip correctly.

**Acceptance Scenarios**:

1. **Given** a new profile with salary=15000, salaryDate=25,
   privacyMode=false, **When** serialized and deserialized, **Then** all
   fields match.
2. **Given** a profile with streakDays=30 and lastStreakDate set to
   yesterday, **When** read, **Then** the streak tracking data is intact.
3. **Given** a profile with onboardingDone=false, **When** the system
   checks onboarding status, **Then** it correctly identifies the user
   has not completed onboarding.

---

### User Story 3 - Track wallets and categories (Priority: P1)

A user manages multiple wallets (cash, bank, mobile wallet) and
categories (19 expense + 6 income defaults) with Arabic names, icons,
colors, visibility toggles, and per-category monthly budgets.

**Why this priority**: Wallets and categories are referenced by every
transaction. They must be complete before any transaction can be created.

**Independent Test**: Create wallets and categories with all attributes
including Arabic names, serialize/deserialize, verify type enums, budget
amounts, and visibility flags round-trip.

**Acceptance Scenarios**:

1. **Given** a wallet with nameAr="كاش", type=cash, balance=5000,
   isHidden=false, **When** serialized and deserialized, **Then** all
   fields match including Arabic text.
2. **Given** a category with monthlyBudget=2000 and isSystem=true,
   **When** deserialized, **Then** the budget and system flag are
   preserved.
3. **Given** a category with type=expense, **When** read, **Then** the
   enum type correctly maps to the expense category type.

---

### User Story 4 - Track subscriptions and installments (Priority: P2)

A user tracks recurring subscriptions (Netflix, AWS) with billing cycle,
renewal dates, and reminder settings, plus installment plans (Valu,
Aman, Bank) with payment progress tracking.

**Why this priority**: These entities drive upcoming-bill alerts,
installment progress bars, and debt calculations for net worth.

**Independent Test**: Create subscription and installment records,
verify billing cycle enums, paid/total installment counts, and
completion flags serialize correctly.

**Acceptance Scenarios**:

1. **Given** a subscription with billingCycle=monthly, cost=199,
   nextRenewalDate in 5 days, **When** serialized, **Then** the
   billing cycle enum and date are preserved.
2. **Given** an installment with paidInstallments=6,
   totalInstallments=12, **When** deserialized, **Then** progress can
   be calculated as 50%.
3. **Given** a completed installment (isCompleted=true), **When** read,
   **Then** the completion status is correct.

---

### User Story 5 - Track assets, savings goals, and net worth (Priority: P2)

A user tracks hardware assets (with depreciation), gold holdings (with
live price), savings goals (with progress and auto-contribute), and
views their overall net worth (cash + assets + savings - debt).

**Why this priority**: These entities power the net worth dashboard,
asset depreciation calculations, and savings goal progress visualizations.

**Independent Test**: Create assets with lifespan, savings goals with
targets, and a net worth snapshot. Verify depreciation-relevant fields
and goal completion logic serialize correctly.

**Acceptance Scenarios**:

1. **Given** a hardware asset with purchasePrice=12000 and
   lifespanMonths=48, **When** read, **Then** monthly depreciation can
   be calculated as 250.
2. **Given** a gold asset with quantity=10 (grams) and
   currentMarketValue based on live price, **When** serialized, **Then**
   quantity and market value are preserved.
3. **Given** a savings goal with targetAmount=50000 and
   currentAmount=25000, **When** read, **Then** progress is calculable
   as 50%.
4. **Given** a net worth record, **When** deserialized, **Then**
   netWorth equals cashTotal + assetTotal + savingsTotal - remainingDebt.

---

### User Story 6 - Shopping list and impulse buy tracking (Priority: P3)

A user maintains a shopping list (items that become transactions when
purchased) and an impulse buy waiting list (30-day cooling period before
deciding to buy or resist).

**Why this priority**: These are secondary features that enhance
financial discipline but are not required for core transaction tracking.

**Independent Test**: Create shopping items and impulse buys, verify
purchase flow fields (actualPrice, purchasedAt, walletId) and impulse
decision fields (decisionDate, decision enum, decidedAt) serialize
correctly.

**Acceptance Scenarios**:

1. **Given** a shopping item with estimatedPrice=500 that gets
   purchased for actualPrice=450 from walletId="w1", **When**
   serialized, **Then** all purchase details are preserved.
2. **Given** an impulse buy added 30 days ago with decision=pending,
   **When** read, **Then** the decisionDate equals addedAt + 30 days.
3. **Given** an impulse buy with decision=resisted and decidedAt set,
   **When** deserialized, **Then** the decision enum and timestamp are
   correct.

---

### User Story 7 - Recurring transaction rules (Priority: P2)

A user defines recurring transaction rules (daily/weekly/monthly/yearly)
that either auto-create transactions silently or prompt for confirmation
via notification.

**Why this priority**: Recurring rules automate repetitive entries like
rent, salary, and utility bills — a core convenience feature.

**Independent Test**: Create a recurring rule with all scheduling fields,
verify frequency enum, dayOfMonth, autoAdd flag, and last run tracking
serialize correctly.

**Acceptance Scenarios**:

1. **Given** a recurring rule with frequency=monthly, dayOfMonth=1,
   autoAdd=true, **When** serialized, **Then** all scheduling fields are
   preserved.
2. **Given** a recurring rule with lastRunDate and nextDate set, **When**
   deserialized, **Then** the scheduling state is intact for the
   background service to process.

---

### Edge Cases

- What happens when a numeric field (salary, amount, balance) contains
  very large values (e.g., 999,999,999.99)?
- How does the system handle null vs zero for optional monetary fields
  (e.g., monthlyBudget=null means "no budget set" vs
  monthlyBudget=0.0)?
- What happens when DateTime fields contain timezone-ambiguous values
  from the backend?
- When an enum field receives an unrecognized value from the backend,
  it deserializes to the `unknown` fallback variant instead of throwing
  an error, preserving the record while flagging the unexpected value.
- What happens when a transaction references a walletId or categoryId
  that no longer exists locally?
- How does serialization handle Arabic text in name/description fields
  with special characters?

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST represent 12 distinct data entities: Profile,
  Wallet, Category, Transaction, Subscription, Installment, Asset,
  SavingsGoal, RecurringTransaction, ShoppingItem, ImpulseBuy, and
  NetWorth.
- **FR-002**: Every entity MUST support lossless serialization to JSON
  and deserialization from JSON (round-trip fidelity).
- **FR-003**: Every entity MUST support immutable value semantics with
  a copy-with mechanism for creating modified instances.
- **FR-004**: Every entity MUST support construction from a Map (for
  compatibility with both Supabase response maps and Hive storage maps).
- **FR-005**: Enum fields (TransactionType, WalletType, CategoryType,
  MoodType, TransactionSource, AssetType, BillingCycle, FrequencyType,
  ImpulseDecision) MUST serialize to/from their string representation.
- **FR-018**: Every enum MUST include an `unknown` fallback variant that
  absorbs unrecognized backend values during deserialization, preventing
  runtime crashes when the backend introduces new enum values before the
  app is updated.
- **FR-006**: The Transaction entity MUST support all 6 foreign-key
  relationships: wallet, category, toWallet (for transfers),
  subscription, installment, recurring rule, and savings goal.
- **FR-007**: The Transaction entity MUST include soft-delete fields
  (isDeleted flag and deletedAt timestamp).
- **FR-008**: The Transaction entity MUST capture contextual metadata:
  location (lat/lng/name), mood, source (manual/sms/voice/recurring/
  api/ocr), raw SMS text, receipt URL, project tag, and reimbursability.
- **FR-009**: The Profile entity MUST store financial identity fields:
  salary, salary date, monthly limit, default currency, finance score,
  streak tracking (days + last date), and preference flags
  (depreciation inclusion, privacy mode, onboarding completion).
- **FR-010**: The Asset entity MUST support depreciation calculation by
  storing purchase price, purchase date, and lifespan in months for
  hardware assets, plus quantity for gold assets.
- **FR-011**: The Installment entity MUST track payment progress with
  both count-based (paidInstallments / totalInstallments) and
  amount-based (paidAmount / totalAmount) fields plus a provider name.
- **FR-012**: The SavingsGoal entity MUST include visual customization
  fields (imageUrl, icon, color), Arabic name variant, monthly target,
  auto-contribute flag, and completion tracking (isCompleted +
  completedAt).
- **FR-013**: The ImpulseBuy entity MUST track the full 30-day waiting
  period lifecycle: URL, image, reason for wanting, calculated decision
  date, and final decision with timestamp.
- **FR-014**: The ShoppingItem entity MUST support the purchase flow by
  tracking estimated vs actual price, project tag, wallet used for
  purchase, and purchase timestamp.
- **FR-015**: The RecurringTransaction entity MUST store scheduling
  fields: frequency enum, day of month, next execution date, last run
  date, active flag, and auto-add preference.
- **FR-016**: Optional monetary fields MUST distinguish between "not
  set" (null) and "zero amount" (0.0).
- **FR-017**: All date/time fields MUST use a consistent format that
  preserves timezone information from the backend.

### Key Entities

- **Profile**: Represents a user's financial identity and preferences.
  One per authenticated user. Stores salary info, gamification state
  (score, streak), and privacy/display settings.
- **Wallet**: A money container (cash, bank account, or mobile wallet).
  Each user has multiple wallets. Balance is read-only from the app
  perspective (updated by database triggers). Has Arabic name, icon,
  color, visibility, and sort order.
- **Category**: A classification for transactions (expense or income
  type). 25 system defaults seeded per user plus custom user-created
  categories. Carries a monthly budget for expense categories.
- **Transaction**: The core financial event. Every money movement is a
  transaction. Links to wallet, category, and optionally to
  subscription, installment, recurring rule, or savings goal. Carries
  rich metadata (location, mood, receipt, project, reimbursement, SMS
  source).
- **Subscription**: A recurring service charge (monthly or yearly).
  Tracks cost, next renewal, reminder preferences, last usage date, and
  active status.
- **Installment**: A structured payment plan. Tracks total vs paid
  amounts and installment counts, provider, linked wallet, monthly
  payment amount, and completion status.
- **Asset**: A user-owned item of value. Hardware assets depreciate over
  a defined lifespan. Gold assets have quantity in grams with live
  market value. Both contribute to net worth.
- **SavingsGoal**: A visual savings target with progress tracking. Has
  target and current amounts, monthly contribution target, deadline,
  visual customization, and auto-contribute automation.
- **RecurringTransaction**: A rule that generates transactions on a
  schedule. Defines amount, category, wallet, frequency, day of month,
  and whether to auto-create or prompt the user.
- **ShoppingItem**: A planned purchase that converts to a transaction
  when bought. Tracks estimated vs actual price, project tag, and
  purchase wallet.
- **ImpulseBuy**: A wanted item on a 30-day cooling period. Stores the
  item details, reason for wanting, decision deadline, and final
  outcome (bought/resisted/pending).
- **NetWorth**: A computed snapshot of the user's total financial
  position: cash + assets + savings - debt.

## Assumptions

- All entity identifiers (id) are UUID strings generated by the backend
  or locally for offline-first creation.
- `userId` on every entity matches the authenticated user from Supabase
  Auth and is used for Row Level Security filtering.
- `createdAt` is an implicit field on most entities for audit purposes,
  even when not listed in the primary schema definition.
- Currency values are stored as doubles in EGP (Egyptian Pound) unless
  otherwise specified by the user's `defaultCurrency` setting.
- Enum serialization uses lowercase string representation matching the
  database column values (e.g., "expense", "income", "transfer").
- The `fromMap` factory is an alias for `fromJson` to maintain
  compatibility with code that uses "map" terminology for Supabase/Hive
  responses.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All 12 data entities pass fromJson/toJson round-trip
  tests with 100% field fidelity (no data loss, no type coercion
  errors).
- **SC-002**: Every entity with enum fields correctly serializes and
  deserializes all enum variants without errors.
- **SC-003**: All foreign-key string fields on the Transaction entity
  (6 relationships) survive serialization round-trips as nullable
  strings.
- **SC-004**: Entity field names match database column names exactly
  (accounting for camelCase-to-snake_case JSON key mapping) to enable
  direct Supabase query result deserialization.
- **SC-005**: Optional fields (nullable) correctly distinguish between
  absent/null values and zero/empty values after deserialization.
- **SC-006**: All 12 entities can be instantiated with only required
  fields (sensible defaults for optional fields) without runtime errors.

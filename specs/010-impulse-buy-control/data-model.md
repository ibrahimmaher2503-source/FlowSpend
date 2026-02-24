# Data Model: Impulse Buy Control

**Feature**: 010-impulse-buy-control
**Date**: 2026-02-24
**Input**: [spec.md](spec.md) — Key Entities section

## Entity: ImpulseBuyItem

Represents an item the user wants to purchase impulsively but chooses to wait 30 days before deciding.

### Attributes

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| `id` | UUID | Primary Key, NOT NULL | Unique identifier for the impulse buy item |
| `user_id` | UUID | Foreign Key (users.id), NOT NULL, Indexed | Owner of this impulse buy item (RLS enforcement) |
| `name` | String | NOT NULL, max 200 chars | Item name/description (required) |
| `estimated_price` | Double? | Nullable, >= 0 | Estimated cost in EGP (optional, used for savings calculation) |
| `url` | String? | Nullable, max 2000 chars | Optional URL to product page |
| `image_url` | String? | Nullable, max 2000 chars | Optional image URL for visual reference |
| `added_at` | DateTime | NOT NULL, Default: now() | Timestamp when item was added to waiting list |
| `decision_date` | DateTime | NOT NULL, Computed: added_at + 30 days | Date when 30-day waiting period expires |
| `decision` | ImpulseDecision | NOT NULL, Default: pending | Current status: pending/bought/resisted |
| `decided_at` | DateTime? | Nullable | Timestamp when user made buy/resist decision |
| `created_at` | DateTime | NOT NULL, Default: now() | Record creation timestamp |
| `updated_at` | DateTime | NOT NULL, Default: now() | Record last update timestamp |
| `is_deleted` | Boolean | NOT NULL, Default: false | Soft delete flag |
| `deleted_at` | DateTime? | Nullable | Soft delete timestamp |

### Enums

#### ImpulseDecision

```dart
enum ImpulseDecision {
  pending,   // Still in 30-day waiting period or expired but no decision yet
  bought,    // User decided to purchase (moved to "اشتريت" archive)
  resisted,  // User resisted the impulse (moved to "مقاومت" archive)
}
```

**JSON Serialization**:
```dart
String toJson() {
  switch (this) {
    case ImpulseDecision.pending: return 'pending';
    case ImpulseDecision.bought: return 'bought';
    case ImpulseDecision.resisted: return 'resisted';
  }
}

static ImpulseDecision fromJson(String json) {
  switch (json) {
    case 'pending': return ImpulseDecision.pending;
    case 'bought': return ImpulseDecision.bought;
    case 'resisted': return ImpulseDecision.resisted;
    default: throw Exception('Unknown ImpulseDecision: $json');
  }
}
```

**Arabic Labels**:
```dart
String toArabicLabel() {
  switch (this) {
    case ImpulseDecision.pending: return 'قائمة الانتظار';
    case ImpulseDecision.bought: return 'اشتريت';
    case ImpulseDecision.resisted: return 'مقاومت';
  }
}
```

### Relationships

- **Belongs to**: `users` table via `user_id` (many-to-one)
  - Constraint: `ON DELETE CASCADE` (when user deleted, all their impulse items deleted)
  - RLS Policy: `auth.uid() = user_id`

- **May link to**: `transactions` table (optional, one-to-one when decision = bought)
  - Relationship: When user taps "آه، اشتريها" (Yes, buy it), AddTransaction screen opens with pre-filled data
  - The created transaction does NOT reference back to impulse_buys (no foreign key)
  - Link is conceptual/temporal: user transitions from impulse item → transaction creation
  - No database constraint needed

### Lifecycle States

```text
[Created] → [Waiting (decision = pending, days_remaining > 0)]
            ↓
          [Expired (decision = pending, days_remaining <= 0)]
            ↓
          [Decision Prompt Shown]
            ↓
          ┌─────────────┴─────────────┐
          ↓                           ↓
    [Bought (decision = bought)]  [Resisted (decision = resisted)]
          ↓                           ↓
    [Moved to "اشتريت" tab]      [Moved to "مقاومت" tab]
          ↓                           ↓
    [AddTransaction opened]       [Celebration animation]
          ↓                           ↓
    [Transaction created]         [Savings incremented]
```

**State Transition Rules**:

1. **Created → Waiting**: Automatic on insert
   - `decision = pending`
   - `decision_date = added_at + 30 days`
   - `decided_at = null`

2. **Waiting → Expired**: Automatic (time-based)
   - No database field changes
   - UI displays glowing border when `days_remaining <= 0`
   - `decision` remains `pending`

3. **Expired → Bought**: User action
   - `decision = bought`
   - `decided_at = now()`
   - User redirected to AddTransaction screen
   - Item moves to "اشتريت" archive tab

4. **Expired → Resisted**: User action
   - `decision = resisted`
   - `decided_at = now()`
   - Celebration animation triggers
   - Item moves to "مقاومت" archive tab

5. **Waiting/Expired → Deleted**: User action (edit/delete flow)
   - `is_deleted = true`
   - `deleted_at = now()`
   - Item removed from UI (hard delete logic optional, spec says "hard delete")

### Validation Rules

Extracted from functional requirements (FR-###):

| Field | Validation Rule | Source |
|-------|----------------|--------|
| `name` | Required (min 1 char, max 200) | FR-001 |
| `estimated_price` | Optional, if provided must be >= 0 | FR-001, FR-119 |
| `url` | Optional, if provided must be valid URL format | FR-001 |
| `image_url` | Optional, if provided must be valid URL format | FR-001 |
| `added_at` | Auto-set to current datetime on creation | FR-002 |
| `decision_date` | Auto-calculated as added_at + 30 days | FR-003 |
| `decision` | Must be one of: pending, bought, resisted | FR-019 |
| `decided_at` | Must be null if decision = pending, required if bought/resisted | FR-014, FR-018 |

### Computed Fields (UI-only, not stored)

| Field | Calculation | Usage |
|-------|-------------|-------|
| `days_remaining` | `decision_date.difference(DateTime.now()).inDays` | Countdown display (FR-004) |
| `days_elapsed` | `DateTime.now().difference(added_at).inDays` | Color transition logic (FR-006, FR-007, FR-008) |
| `progress_percentage` | `days_elapsed / 30.0 * 100` | Circular arc fill (FR-005) |
| `is_expired` | `days_remaining <= 0 && decision == pending` | Decision prompt trigger (FR-011) |

### Indexes

| Index Name | Columns | Type | Purpose |
|------------|---------|------|---------|
| `idx_impulse_buys_user_id` | `user_id` | B-tree | RLS filtering, user's item queries |
| `idx_impulse_buys_decision` | `decision` | B-tree | Tab filtering (waiting/bought/resisted) |
| `idx_impulse_buys_deleted` | `is_deleted` | B-tree | Filter out soft-deleted items |
| `idx_impulse_buys_decision_date` | `decision_date` | B-tree | Find expired items efficiently |

**Composite Index** (optional optimization):
```sql
CREATE INDEX idx_impulse_buys_active_items
ON impulse_buys(user_id, is_deleted, decision)
WHERE is_deleted = false;
```
Purpose: Fast retrieval of active items per user with decision filtering

### Database Schema (Supabase PostgreSQL)

```sql
CREATE TABLE impulse_buys (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  name TEXT NOT NULL CHECK (char_length(name) <= 200),
  estimated_price NUMERIC(10, 2) CHECK (estimated_price >= 0),
  url TEXT CHECK (char_length(url) <= 2000),
  image_url TEXT CHECK (char_length(image_url) <= 2000),
  added_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  decision_date TIMESTAMPTZ NOT NULL,
  CONSTRAINT decision_date_must_be_30_days_after_added
    CHECK (decision_date = added_at + INTERVAL '30 days'),
  decision TEXT NOT NULL DEFAULT 'pending' CHECK (decision IN ('pending', 'bought', 'resisted')),
  decided_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  is_deleted BOOLEAN NOT NULL DEFAULT false,
  deleted_at TIMESTAMPTZ
);

-- Indexes
CREATE INDEX idx_impulse_buys_user_id ON impulse_buys(user_id);
CREATE INDEX idx_impulse_buys_decision ON impulse_buys(decision);
CREATE INDEX idx_impulse_buys_deleted ON impulse_buys(is_deleted);
CREATE INDEX idx_impulse_buys_decision_date ON impulse_buys(decision_date);

-- RLS Policy
ALTER TABLE impulse_buys ENABLE ROW LEVEL SECURITY;

CREATE POLICY impulse_buys_select_policy ON impulse_buys
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY impulse_buys_insert_policy ON impulse_buys
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY impulse_buys_update_policy ON impulse_buys
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY impulse_buys_delete_policy ON impulse_buys
  FOR DELETE USING (auth.uid() = user_id);

-- Trigger to auto-update updated_at
CREATE TRIGGER update_impulse_buys_updated_at
  BEFORE UPDATE ON impulse_buys
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

### Hive Model (Local Storage)

```dart
@HiveType(typeId: 8) // TODO: Verify next available type ID in lib/core/config/hive_config.dart
                      // Current known IDs: Check HiveConfig.registerAdapters() for existing typeIds
class HiveImpulseBuy {
  @HiveField(0) final String id;
  @HiveField(1) final String userId;
  @HiveField(2) final String name;
  @HiveField(3) final double? estimatedPrice;
  @HiveField(4) final String? url;
  @HiveField(5) final String? imageUrl;
  @HiveField(6) final DateTime addedAt;
  @HiveField(7) final DateTime decisionDate;
  @HiveField(8) final String decision; // Store enum as string
  @HiveField(9) final DateTime? decidedAt;
  @HiveField(10) final DateTime createdAt;
  @HiveField(11) final DateTime updatedAt;
  @HiveField(12) final bool isDeleted;
  @HiveField(13) final DateTime? deletedAt;

  // Constructor, fromModel, toModel methods...
}
```

### Freezed Model (Domain)

```dart
@freezed
class ImpulseBuyModel with _$ImpulseBuyModel {
  const factory ImpulseBuyModel({
    required String id,
    required String userId,
    required String name,
    double? estimatedPrice,
    String? url,
    String? imageUrl,
    required DateTime addedAt,
    required DateTime decisionDate,
    required ImpulseDecision decision,
    DateTime? decidedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(false) bool isDeleted,
    DateTime? deletedAt,
  }) = _ImpulseBuyModel;

  factory ImpulseBuyModel.fromJson(Map<String, dynamic> json) =>
      _$ImpulseBuyModelFromJson(json);
}
```

## Summary

**Entities**: 1 (ImpulseBuyItem)
**Enums**: 1 (ImpulseDecision)
**Relationships**: 1 (belongs to User)
**Lifecycle States**: 5 (Created → Waiting → Expired → [Bought|Resisted])
**Validation Rules**: 8
**Computed Fields**: 4 (UI-only)
**Indexes**: 4 + 1 optional composite

**Next**: Generate quickstart.md with test scenarios for add/countdown/decide flows

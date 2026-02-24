# Feature Specification: Impulse Buy Control — 30-Day Waiting List

**Feature Branch**: `010-impulse-buy-control`
**Created**: 2026-02-24
**Status**: Draft
**Input**: User description: "Impulse buy — 30-day waiting list with countdown timer, resistance tracking, and celebration animations"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Add Item to Waiting List (Priority: P1)

User can add an item they want to buy impulsively to a 30-day waiting list to prevent impulse purchases.

**Why this priority**: Core value proposition - delays gratification to reduce impulse buying. Essential MVP functionality.

**Independent Test**: User can add an item with name and price, see it appear in the waiting list with a countdown timer showing days remaining. Delivers immediate value by creating awareness and delay.

**Acceptance Scenarios**:

1. **Given** user is on impulse buy screen, **When** they tap "Add Item" button, **Then** a form appears with fields for item name, estimated price, optional URL, and optional image
2. **Given** user fills item details and submits, **When** form is valid, **Then** item is added to waiting list with 30-day countdown starting from current date
3. **Given** item is added to list, **When** user views waiting list, **Then** item displays with countdown timer showing remaining days and progress indicator
4. **Given** multiple items in list, **When** user views list, **Then** items are sorted by days remaining (least time first)

---

### User Story 2 - Visual Countdown Progress (Priority: P1)

User sees a visual countdown with color-coded progress to understand time remaining at a glance.

**Why this priority**: Essential visual feedback for the waiting mechanism. Without clear progress indication, users can't track the waiting period effectively.

**Independent Test**: View items in waiting list and verify countdown timer shows correct days remaining with appropriate color coding. Can be tested by adding items with different wait times.

**Acceptance Scenarios**:

1. **Given** item is 0-7 days into waiting period, **When** user views item, **Then** countdown shows purple color and displays days elapsed out of 30
2. **Given** item is 8-20 days into waiting period, **When** user views item, **Then** countdown shows amber/yellow color
3. **Given** item is 21-30 days into waiting period, **When** user views item, **Then** countdown shows green color
4. **Given** item countdown is at any stage, **When** user views it, **Then** circular arc progress fills proportionally (days elapsed / 30)
5. **Given** item has 15 days remaining, **When** user views it, **Then** center of countdown shows "15" in large bold text

---

### User Story 3 - Make Purchase Decision (Priority: P2)

When 30 days expire, user is prompted to decide whether to purchase the item or resist the impulse.

**Why this priority**: Core decision point that determines behavior change outcome. Required to complete the impulse control loop.

**Independent Test**: Wait for or manually set an item to expire (0 days remaining), verify decision prompt appears with buy/resist options and appropriate actions execute.

**Acceptance Scenarios**:

1. **Given** item reaches 0 days remaining (30 days elapsed), **When** user views the item, **Then** card border shows animated purple glow pulse
2. **Given** expired item is displayed, **When** user views it, **Then** card shows prompt "هل لسه عايزها؟" (Do you still want it?) with two action buttons
3. **Given** user sees decision prompt, **When** they tap "آه، اشتريها" (Yes, buy it), **Then** AddTransaction screen opens with item name and estimated price pre-filled
4. **Given** user taps buy button and completes transaction, **When** transaction is saved, **Then** item is marked as 'bought' with decision timestamp and moved to "اشتريت" (Bought) archive tab
5. **Given** user sees decision prompt, **When** they tap "لا، قاومت!" (No, I resisted!), **Then** resistance celebration triggers and item decision is saved as 'resisted'

---

### User Story 4 - Resistance Celebration (Priority: P3)

When user resists an impulse purchase, they receive positive reinforcement through celebratory animation.

**Why this priority**: Gamification element that reinforces positive behavior. Enhances user engagement and motivation but not essential for core functionality.

**Independent Test**: Trigger resistance decision on an expired item and verify celebration animation plays correctly before item moves to archive.

**Acceptance Scenarios**:

1. **Given** user taps resist button on expired item, **When** decision is confirmed, **Then** micro animation overlay appears on the card
2. **Given** celebration starts, **When** animation plays, **Then** 💪 emoji flies upward from card with fade-out effect
3. **Given** emoji animation is triggered, **When** it plays, **Then** confetti overlay appears for 1.5 seconds
4. **Given** celebration completes, **When** animations finish, **Then** item is marked as 'resisted' with decision timestamp and moved to "مقاومت" (Resisted) archive tab
5. **Given** item moves to resisted tab, **When** user views archive, **Then** resistance count increments in gamification stats (if implemented)

---

### User Story 5 - View Archived Decisions (Priority: P3)

User can view history of bought and resisted items to track their impulse control progress.

**Why this priority**: Provides accountability and progress tracking. Supports long-term behavior change but not critical for initial usage.

**Independent Test**: Make buy and resist decisions on different items, then verify archive tabs show correct items in their respective categories with decision dates.

**Acceptance Scenarios**:

1. **Given** user is on impulse buy screen, **When** they view tabs, **Then** three tabs are available: "قائمة الانتظار" (Waiting List - default), "اشتريت" (Bought), "مقاومت" (Resisted)
2. **Given** user taps "اشتريت" tab, **When** tab switches, **Then** all items marked as 'bought' are displayed with purchase date and final amount
3. **Given** user taps "مقاومت" tab, **When** tab switches, **Then** all items marked as 'resisted' are displayed with resistance date
4. **Given** archived items are displayed, **When** user views them, **Then** items show original estimated price and actual decision made
5. **Given** user views resisted tab, **When** they scroll through items, **Then** total money saved (sum of resisted item prices) is displayed at top

---

### User Story 6 - Manage Waiting Items (Priority: P4)

User can edit or delete items still in the waiting period.

**Why this priority**: Nice-to-have for flexibility but not essential. Users can always wait out the period or add a new item.

**Independent Test**: Add an item to waiting list, then edit its details or delete it entirely and verify changes persist.

**Acceptance Scenarios**:

1. **Given** item is in waiting list (not expired), **When** user long-presses or swipes on item, **Then** edit and delete options appear
2. **Given** user selects edit option, **When** edit sheet opens, **Then** current name, price, URL, and image are pre-filled and editable
3. **Given** user modifies item details, **When** they save changes, **Then** item updates while keeping the same original added date (countdown doesn't reset)
4. **Given** user selects delete option, **When** they confirm deletion, **Then** item is removed from waiting list
5. **Given** user deletes an item, **When** deletion completes, **Then** no trace of item remains (hard delete, not archived)

---

### Edge Cases

- **What happens when user adds item with no price?** System allows but shows "السعر غير محدد" (Price not specified) - estimated savings won't be calculated in resisted total
- **What happens when countdown reaches 0 but user doesn't make decision immediately?** Item remains in waiting list with "منتهي" (Expired) status and glowing border until user makes decision
- **What happens if user has no active internet when adding item?** Item is saved locally (offline-first) and synced to Supabase when connection restores
- **What happens when user has 50+ items in waiting list?** List remains performant with virtual scrolling; optional filter/sort controls could be added if needed
- **What happens when user navigates away during resistance celebration animation?** Animation completes in background, item still moves to resisted archive correctly
- **What happens when user adds same item twice?** System allows duplicates (user may want to track multiple purchase urges for same item over time)
- **What happens when waiting period spans month change?** Countdown continues correctly across months using actual date arithmetic
- **What happens when user buys item but doesn't complete transaction form?** Item remains in expired state with decision pending (not moved to bought archive until transaction saved)

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST allow users to add impulse buy items with name (required), estimated price (optional), URL (optional), and image URL (optional)
- **FR-002**: System MUST automatically set added_at timestamp to current datetime when item is created
- **FR-003**: System MUST calculate decision_date as added_at + 30 days
- **FR-004**: System MUST display countdown timer showing days remaining (decision_date - current_date)
- **FR-005**: System MUST show countdown progress as circular arc filled from 0% to 100% over 30-day period
- **FR-006**: System MUST apply purple color to countdown when 0-7 days elapsed
- **FR-007**: System MUST apply amber color to countdown when 8-20 days elapsed
- **FR-008**: System MUST apply green color to countdown when 21-30 days elapsed
- **FR-009**: System MUST update countdown display every 5 minutes while screen is active
- **FR-010**: System MUST show animated purple glow pulse on card border when item reaches 0 days remaining
- **FR-011**: System MUST display decision prompt "هل لسه عايزها؟" when days_remaining <= 0
- **FR-012**: System MUST provide two decision buttons: "آه، اشتريها" (buy) and "لا، قاومت!" (resist)
- **FR-013**: System MUST open AddTransaction screen with pre-filled name and amount when user taps buy button
- **FR-014**: System MUST mark item as 'bought', save decision timestamp, and move to "اشتريت" tab when transaction is completed
- **FR-015**: System MUST trigger celebration animation sequence when user taps resist button
- **FR-016**: Celebration animation MUST show 💪 emoji flying upward with fade-out effect
- **FR-017**: Celebration animation MUST display confetti overlay for exactly 1.5 seconds
- **FR-018**: System MUST mark item as 'resisted', save decision timestamp, and move to "مقاومت" tab after celebration completes
- **FR-019**: System MUST display three tabs: "قائمة الانتظار" (waiting list - default), "اشتريت" (bought), "مقاومت" (resisted)
- **FR-020**: System MUST sort waiting list items by days remaining (least time first)
- **FR-021**: System MUST allow users to edit item details (name, price, URL, image) while item is in waiting list
- **FR-022**: Editing item MUST NOT reset the countdown timer or change the original added_at date
- **FR-023**: System MUST allow users to delete items from waiting list
- **FR-024**: Deleted items MUST be permanently removed (hard delete, not soft delete)
- **FR-025**: System MUST display total money saved (sum of estimated prices of resisted items) at top of resisted tab
- **FR-026**: System MUST support offline-first architecture - items can be added/edited/deleted without internet
- **FR-027**: System MUST sync local changes to Supabase when internet connection is available
- **FR-028**: Countdown calculations MUST use actual date arithmetic (not affected by timezone or month boundaries)
- **FR-029**: System MUST persist item state across app restarts

### Key Entities

- **ImpulseBuyItem**: Represents an item user wants to purchase
  - Attributes: id (UUID), user_id, name, estimated_price (nullable), url (nullable), image_url (nullable), added_at (DateTime), decision_date (DateTime = added_at + 30 days), decision (enum: pending/bought/resisted), decided_at (DateTime nullable), created_at, updated_at, is_deleted (soft delete flag)
  - Relationships: Belongs to User; May link to Transaction if decision = bought
  - Lifecycle: Created → Waiting (30 days) → Decision Made → Archived (bought/resisted) or Deleted

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Users can add an impulse buy item and see it in waiting list within 2 seconds
- **SC-002**: Countdown timer accurately reflects days remaining with <1 day margin of error
- **SC-003**: Visual progress indicator fills proportionally to time elapsed (±2% accuracy)
- **SC-004**: Color transitions occur at exactly 7-day and 20-day marks
- **SC-005**: Decision prompt appears immediately when item reaches expiration (0 days)
- **SC-006**: Resistance celebration animation completes within 2 seconds
- **SC-007**: Item moves to correct archive tab within 1 second of decision
- **SC-008**: 90% of users can add their first impulse item within 30 seconds of opening the screen
- **SC-009**: Total savings calculation on resisted tab is accurate (matches sum of all resisted item prices)
- **SC-010**: System supports at least 100 items in waiting list without performance degradation
- **SC-011**: Offline functionality works - items can be added without internet and sync when connection restored
- **SC-012**: Users can complete buy-or-resist decision in under 10 seconds from seeing the prompt

## Assumptions

1. **User engagement**: Users will check the app periodically during the 30-day wait period to see countdown progress
2. **Default behavior**: Items stay in expired state indefinitely until user makes a decision (no auto-archiving)
3. **Transaction integration**: AddTransaction screen already exists and accepts pre-filled name/amount parameters
4. **Animation library**: Flutter's built-in animation capabilities are sufficient for countdown updates and celebration effects
5. **Confetti implementation**: Confetti overlay can be implemented using existing animation package (lottie) or custom painter
6. **Image handling**: Image URLs are stored as strings; actual image loading/caching handled by existing image infrastructure
7. **Notification**: No push notifications for item expiration (user must open app to see expired items) - can be added in future iteration
8. **Gamification stats**: Resistance count mentioned in FR-018 assumes basic gamification system exists or will be added separately
9. **Price format**: Estimated price is stored as double in EGP currency (consistent with rest of app)
10. **Tab persistence**: Last viewed tab (waiting/bought/resisted) resets to waiting list on each app launch

## Open Questions

None - specification is complete with reasonable defaults for all ambiguous areas.

## Out of Scope

The following are explicitly NOT included in this feature:

1. **Push notifications** when items expire (can be added as enhancement)
2. **Sharing resisted items** to social media for accountability
3. **AI-powered price tracking** to show if item price changed during waiting period
4. **Recurring impulse items** (e.g., monthly subscription temptations)
5. **Import from shopping cart** links from e-commerce sites
6. **Group accountability** features (sharing waiting list with friends)
7. **Customizable waiting period** (fixed at 30 days for this version)
8. **Analytics dashboard** showing impulse buying patterns over time
9. **Budget integration** to compare savings vs spending goals
10. **Email reminders** when items are about to expire

## Notes

- Feature aligns with FlowSpend's behavioral finance goals (reducing impulse spending, increasing mindfulness)
- Visual design leverages existing Cairo font and dark theme color system
- Countdown timer colors match app's design system: primary purple (#6C63FF), amber (#F59E0B), success green (#10B981)
- Feature can be demonstrated as standalone screen in bottom navigation or as subsection under "Manage" tab
- Consider adding analytics events to track: items_added, items_bought, items_resisted, average_wait_time, total_savings for future insights

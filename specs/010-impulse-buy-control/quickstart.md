# Quickstart: Impulse Buy Control — Test Scenarios

**Feature**: 010-impulse-buy-control
**Date**: 2026-02-24
**Purpose**: Manual testing scenarios for validating the implementation

## Prerequisites

Before running these scenarios:
- ✅ FlowSpend app installed on device/emulator
- ✅ User logged in with valid account
- ✅ App has internet connection (for initial Supabase sync)
- ✅ System date/time set correctly (for countdown accuracy)

## Scenario 1: Add Item to Waiting List (P1)

**User Story**: User can add an item they want to buy impulsively to a 30-day waiting list

**Steps**:
1. Open FlowSpend app
2. Navigate to "Impulse Buy" screen (from Manage tab or bottom nav)
3. Tap floating action button (+ icon with "إضافة عنصر" label)
4. In the bottom sheet form:
   - Enter item name: "iPhone 15 Pro"
   - Enter estimated price: "45000" (optional)
   - Enter URL: "https://apple.com/iphone-15-pro" (optional)
   - Leave image URL empty
5. Tap "حفظ" (Save) button

**Expected Results**:
- ✅ Form validates (name is required)
- ✅ Bottom sheet closes
- ✅ Item appears in "قائمة الانتظار" (Waiting List) tab
- ✅ Item shows countdown timer with ~30 days remaining
- ✅ Countdown timer has purple color (0-7 days elapsed)
- ✅ Item saved to Hive immediately (<2 seconds)
- ✅ Item synced to Supabase in background

**Validation**:
```dart
// Check Hive
final hiveBox = await Hive.openBox<HiveImpulseBuy>('impulse_buys');
expect(hiveBox.values.where((i) => i.name == 'iPhone 15 Pro').length, equals(1));

// Check Riverpod state
final items = ref.read(waitingItemsProvider);
expect(items.any((i) => i.name == 'iPhone 15 Pro'), isTrue);
expect(items.first.decision, equals(ImpulseDecision.pending));
```

---

## Scenario 2: Visual Countdown Progress (P1)

**User Story**: User sees visual countdown with color-coded progress

**Setup**:
- 3 items added at different times:
  1. "Item A" added 2 days ago (28 days remaining → purple)
  2. "Item B" added 15 days ago (15 days remaining → amber)
  3. "Item C" added 25 days ago (5 days remaining → green)

**Steps**:
1. Open Impulse Buy screen
2. Observe countdown timers on each item card

**Expected Results**:
- ✅ Item A: Purple countdown, shows "28", arc ~7% filled
- ✅ Item B: Amber countdown, shows "15", arc ~50% filled
- ✅ Item C: Green countdown, shows "5", arc ~83% filled
- ✅ All timers update when screen refreshed (pull-to-refresh)
- ✅ Days remaining numbers are accurate (±1 day tolerance)

**Validation**:
```dart
// Test color logic
expect(getCountdownColor(5), equals(AppColors.primary));     // 0-7 days → purple
expect(getCountdownColor(15), equals(AppColors.accent));     // 8-20 days → amber
expect(getCountdownColor(25), equals(AppColors.success));    // 21-30 days → green

// Test progress percentage
expect(getProgressPercentage(15), closeTo(0.50, 0.02));      // 50% ± 2%
expect(getProgressPercentage(25), closeTo(0.83, 0.02));      // 83% ± 2%
```

---

## Scenario 3: Make Purchase Decision — Buy (P2)

**User Story**: When 30 days expire, user decides to purchase the item

**Setup**:
- Add item "Nike Shoes" with price 3000 EGP
- **Manually set** `added_at` to 30 days ago (for testing: modify Hive record)

**Steps**:
1. Open Impulse Buy screen
2. Observe "Nike Shoes" card has:
   - Glowing purple border (animated pulse)
   - Decision prompt: "هل لسه عايزها؟" (Do you still want it?)
   - Two buttons: "آه، اشتريها" (Yes, buy it) | "لا، قاومت!" (No, I resisted!)
3. Tap "آه، اشتريها" button

**Expected Results**:
- ✅ AddTransaction screen opens
- ✅ Name field pre-filled: "Nike Shoes"
- ✅ Amount field pre-filled: "3000"
- ✅ User completes transaction form and saves
- ✅ "Nike Shoes" disappears from waiting list
- ✅ "Nike Shoes" appears in "اشتريت" (Bought) archive tab
- ✅ Item shows: decision = bought, decided_at = current timestamp

**Validation**:
```dart
// After completing transaction
final boughtItems = ref.read(boughtItemsProvider);
expect(boughtItems.any((i) => i.name == 'Nike Shoes'), isTrue);
expect(boughtItems.first.decision, equals(ImpulseDecision.bought));
expect(boughtItems.first.decidedAt, isNotNull);
```

---

## Scenario 4: Make Purchase Decision — Resist (P2)

**User Story**: When 30 days expire, user resists the impulse purchase

**Setup**:
- Add item "Expensive Watch" with price 25000 EGP
- Manually set `added_at` to 30 days ago

**Steps**:
1. Open Impulse Buy screen
2. Observe "Expensive Watch" card with decision prompt
3. Tap "لا، قاومت!" (No, I resisted!) button

**Expected Results**:
- ✅ Celebration animation triggers:
  - 💪 emoji appears and flies upward with fade-out
  - Confetti particles appear for 1.5 seconds
- ✅ After animation (~2 seconds total):
  - "Expensive Watch" disappears from waiting list
  - "Expensive Watch" appears in "مقاومت" (Resisted) archive tab
- ✅ Total savings at top of resisted tab shows: "+25,000 ج.م"
- ✅ Item shows: decision = resisted, decided_at = current timestamp

**Validation**:
```dart
// After resist decision
final resistedItems = ref.read(resistedItemsProvider);
expect(resistedItems.any((i) => i.name == 'Expensive Watch'), isTrue);
expect(resistedItems.first.decision, equals(ImpulseDecision.resisted));

// Check savings calculation
final savings = ref.read(totalSavingsProvider);
expect(savings, equals(25000.0));
```

---

## Scenario 5: View Archived Decisions (P3)

**User Story**: User can view history of bought and resisted items

**Setup**:
- 3 items in "اشتريت" tab (bought decisions)
- 5 items in "مقاومت" tab (resisted decisions)

**Steps**:
1. Open Impulse Buy screen
2. Tap "اشتريت" tab

**Expected Results**:
- ✅ Shows 3 bought items
- ✅ Each item displays: name, price, purchase date
- ✅ No countdown timer shown (archived)
- ✅ Items sorted by decided_at (most recent first)

**Steps (continued)**:
3. Tap "مقاومت" tab

**Expected Results**:
- ✅ Shows 5 resisted items
- ✅ Each item displays: name, price, resistance date
- ✅ Top of screen shows total savings calculation
- ✅ If prices are: [3000, 5000, 2000, 10000, 5000] → total = "25,000 ج.م"

**Validation**:
```dart
final boughtItems = ref.read(boughtItemsProvider);
final resistedItems = ref.read(resistedItemsProvider);
final savings = ref.read(totalSavingsProvider);

expect(boughtItems.length, equals(3));
expect(resistedItems.length, equals(5));
expect(savings, equals(25000.0));
```

---

## Scenario 6: Edit Waiting Item (P4)

**User Story**: User can edit item details while in waiting period

**Setup**:
- Add item "Headphones" with price 1500 EGP (15 days into waiting period)

**Steps**:
1. Open Impulse Buy screen
2. Long-press or swipe on "Headphones" card
3. Tap "تعديل" (Edit) option
4. In edit sheet:
   - Change name to "Sony Headphones WH-1000XM5"
   - Change price to "8000"
   - Add URL: "https://sony.com/wh-1000xm5"
5. Tap "حفظ" (Save)

**Expected Results**:
- ✅ Edit sheet opens with current values pre-filled
- ✅ Form validates changes
- ✅ Item updates in list with new name, price, URL
- ✅ Countdown timer **does not reset** (still shows 15 days remaining)
- ✅ `added_at` remains unchanged (original date)
- ✅ `updated_at` changes to current timestamp

**Validation**:
```dart
final item = ref.read(waitingItemsProvider).firstWhere((i) => i.name.contains('Sony'));
expect(item.name, equals('Sony Headphones WH-1000XM5'));
expect(item.estimatedPrice, equals(8000.0));
expect(item.url, equals('https://sony.com/wh-1000xm5'));
expect(item.addedAt, equals(originalAddedAt)); // Unchanged
expect(item.decisionDate, equals(originalDecisionDate)); // Unchanged
```

---

## Scenario 7: Delete Waiting Item (P4)

**User Story**: User can delete item from waiting list

**Setup**:
- Add item "Random Gadget" with price 500 EGP

**Steps**:
1. Open Impulse Buy screen
2. Long-press or swipe on "Random Gadget" card
3. Tap "حذف" (Delete) option
4. Confirm deletion in dialog

**Expected Results**:
- ✅ Confirmation dialog appears
- ✅ After confirmation, item disappears from waiting list
- ✅ Item is **hard deleted** (not in archive tabs)
- ✅ No trace in Hive or Supabase (or soft-deleted with is_deleted=true)

**Validation**:
```dart
final allItems = ref.read(impulseBuyProvider).valueOrNull ?? [];
expect(allItems.any((i) => i.name == 'Random Gadget'), isFalse);
```

---

## Scenario 8: Offline Mode (Constitution Compliance)

**User Story**: Feature works offline following Constitution Principle I

**Steps**:
1. **Enable airplane mode** on device
2. Open Impulse Buy screen
3. Add item "Offline Item" with price 100 EGP
4. Observe countdown timer updates
5. **Disable airplane mode**
6. Wait for background sync (max 30 seconds)

**Expected Results**:
- ✅ Item added instantly (<2 seconds) while offline
- ✅ Item saved to Hive
- ✅ Item added to SyncQueue
- ✅ Countdown timer displays correctly even offline
- ✅ When back online, item syncs to Supabase automatically
- ✅ No errors or blocking during offline operation

**Validation**:
```dart
// Check sync queue
final syncQueue = await Hive.openBox<HiveSyncQueueItem>('sync_queue');
expect(syncQueue.values.any((item) =>
  item.table == 'impulse_buys' &&
  item.payload['name'] == 'Offline Item'
), isTrue);

// After online
await Future.delayed(Duration(seconds: 30));
expect(syncQueue.values.where((item) => item.table == 'impulse_buys').length, equals(0));
```

---

## Scenario 9: Edge Case — Item with No Price (Constitution Compliance)

**User Story**: System handles items without estimated price

**Steps**:
1. Add item "Free Sample" with **no price** (leave field empty)
2. Wait 30 days (manually set added_at)
3. Resist the item

**Expected Results**:
- ✅ Item added successfully
- ✅ Card shows "السعر غير محدد" (Price not specified)
- ✅ Countdown and decision flow work normally
- ✅ After resisting, total savings **does not** include this item
- ✅ No crashes or null pointer exceptions

**Validation**:
```dart
final item = ImpulseBuyModel(
  id: uuid(),
  userId: currentUserId,
  name: 'Free Sample',
  estimatedPrice: null, // No price
  addedAt: DateTime.now(),
  decisionDate: DateTime.now().add(Duration(days: 30)),
  decision: ImpulseDecision.pending,
  createdAt: DateTime.now(),
  updatedAt: DateTime.now(),
);

// After resisting
final savings = ref.read(totalSavingsProvider);
expect(savings, equals(0.0)); // Free Sample not counted
```

---

## Scenario 10: RTL and Arabic Compliance (Constitution Principle VI)

**User Story**: All UI elements follow RTL layout and Arabic localization

**Steps**:
1. Open Impulse Buy screen
2. Observe layout and text

**Expected Results**:
- ✅ Tab labels: "قائمة الانتظار", "اشتريت", "مقاومت" (right-to-left order)
- ✅ Decision prompt: "هل لسه عايزها؟"
- ✅ Buttons: "آه، اشتريها", "لا، قاومت!" (right button first)
- ✅ All text uses Cairo font (no system font fallback)
- ✅ Countdown numbers: Western digits by default (0-9)
- ✅ Currency: "25,000 ج.م" (Arabic or English, consistent)
- ✅ Date format: "الثلاثاء، ٢٠ يناير ٢٠٢٥" (if Arabic numbers enabled)
- ✅ Card layout flows right-to-left (image/icon on right, text on left)

**Validation**:
```dart
// Check AppStrings usage
expect(AppStrings.impulseBuyTitle, equals('قائمة الانتظار'));
expect(AppStrings.decisionPrompt, equals('هل لسه عايزها؟'));
expect(AppStrings.buyButton, equals('آه، اشتريها'));
expect(AppStrings.resistButton, equals('لا، قاومت!'));

// Check Cairo font
final textStyle = Theme.of(context).textTheme.bodyLarge;
expect(textStyle?.fontFamily, equals('Cairo'));
```

---

## Performance Benchmarks (Success Criteria)

Run these measurements to validate SC-### requirements:

| Metric | Target | How to Measure |
|--------|--------|----------------|
| Item addition time | <2 seconds | Tap "Save" → item appears in list |
| Countdown accuracy | <1 day margin | Compare days_remaining to manual calculation |
| Progress fill accuracy | ±2% | Visual inspection of arc fill percentage |
| Celebration animation duration | ~2 seconds | Stopwatch from resist tap to archive appearance |
| First item add time (new user) | <30 seconds | From screen open to first item saved |
| 100+ items performance | No lag | Add 100 items, scroll list, check frame rate |
| Offline item add | <2 seconds | Airplane mode, add item, measure time |
| Background sync time | <30 seconds | Go online, wait for sync queue to drain |

**Success Threshold**: All metrics must meet or beat targets for SC-001 through SC-012 compliance.

---

## Troubleshooting

### Issue: Countdown not updating
- **Check**: Timer.periodic is active (5-minute interval)
- **Fix**: Pull-to-refresh to force update, or restart app

### Issue: Colors not transitioning correctly
- **Check**: `days_elapsed` calculation (should be DateTime.now() - added_at)
- **Fix**: Verify getCountdownColor() thresholds at 7 and 20 days

### Issue: Decision prompt not showing
- **Check**: `days_remaining <= 0` condition
- **Fix**: Manually set added_at to 31+ days ago, verify decision = pending

### Issue: Celebration animation not playing
- **Check**: AnimationController properly initialized and disposed
- **Fix**: Verify SingleTickerProviderStateMixin and _controller.forward() called

### Issue: Total savings incorrect
- **Check**: Filter logic for resistedItemsProvider
- **Fix**: Verify only items with estimatedPrice != null are summed

### Issue: Offline sync failing
- **Check**: HiveSyncQueue has pending items, connectivity listener active
- **Fix**: Force sync via SyncService.drainQueue(), check error logs

---

**Next Step**: Implementation begins with Phase 2 task generation via `/speckit.tasks`

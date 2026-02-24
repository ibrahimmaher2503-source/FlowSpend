# Research: Impulse Buy Control — 30-Day Waiting List

**Feature**: 010-impulse-buy-control
**Date**: 2026-02-24
**Status**: Complete

This document captures technical research decisions made during implementation planning.

## Research Areas

### R1: Countdown Timer Implementation

**Decision**: Use StatefulWidget with periodic Timer for countdown updates

**Rationale**:
- Flutter's `Timer.periodic` provides built-in mechanism for timed updates
- Updates every 5 minutes balances accuracy vs battery/performance (FR-009)
- No need for complex stream controllers or animation controllers for simple countdown
- Dispose pattern prevents memory leaks when widget unmounts

**Alternatives Considered**:
1. **Stream with StreamBuilder** — Rejected: Overkill for simple periodic updates, adds complexity
2. **AnimationController** — Rejected: Designed for smooth animations, not discrete time intervals
3. **Provider with ChangeNotifier** — Rejected: Global state unnecessary, countdown is widget-local

**Implementation Pattern**:
```dart
class CountdownTimer extends StatefulWidget {
  final DateTime decisionDate;

  @override
  State<CountdownTimer> createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  late Timer _timer;
  late int _daysRemaining;

  @override
  void initState() {
    super.initState();
    _updateCountdown();
    _timer = Timer.periodic(Duration(minutes: 5), (_) {
      setState(() => _updateCountdown());
    });
  }

  void _updateCountdown() {
    _daysRemaining = widget.decisionDate.difference(DateTime.now()).inDays;
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Circular arc progress + text display
  }
}
```

---

### R2: Date Arithmetic for 30-Day Period

**Decision**: Use DateTime.add(Duration(days: 30)) for decision date calculation

**Rationale**:
- Dart's DateTime handles month boundaries, leap years, and timezone automatically (FR-028)
- `Duration(days: 30)` is explicit and clear (not ambiguous like "1 month")
- Calculation happens once on item creation, stored in `decision_date` field
- Countdown displays `decisionDate.difference(DateTime.now()).inDays`

**Alternatives Considered**:
1. **Store days_to_wait and calculate on read** — Rejected: Extra computation on every display, violates DRY
2. **Use third-party date library** — Rejected: Unnecessary dependency, DateTime is sufficient
3. **Store Unix timestamp** — Rejected: Less readable, DateTime provides better API

**Edge Cases Handled**:
- Month boundary: Feb 15 + 30 days = Mar 17 ✅ (DateTime handles)
- Leap year: Feb 29 + 30 days = Mar 30 ✅ (DateTime handles)
- Timezone changes: Use DateTime.now() consistently in local timezone ✅
- Negative days (overdue): `max(0, daysRemaining)` ensures non-negative display ✅

---

### R3: Celebration Animation Pattern

**Decision**: Layered AnimatedContainer + FadeTransition for emoji and confetti

**Rationale**:
- Simple Flutter built-in animations (no Lottie/Rive dependency needed)
- AnimatedContainer for emoji upward movement (y-offset transition)
- FadeTransition for emoji fade-out and confetti overlay
- Duration: 1.5 seconds total (FR-017) balances delight vs. user wait time
- Complies with Principle VII (Simplicity) — no over-engineering

**Alternatives Considered**:
1. **Lottie animation** — Rejected: External asset management, larger bundle size, overkill for simple effect
2. **Rive animation** — Rejected: Same reasons as Lottie, unnecessary complexity
3. **Custom painting** — Rejected: More code, harder to maintain than declarative widgets

**Implementation Pattern**:
```dart
class CelebrationOverlay extends StatefulWidget {
  final VoidCallback onComplete;

  @override
  State<CelebrationOverlay> createState() => _CelebrationOverlayState();
}

class _CelebrationOverlayState extends State<CelebrationOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(0, -1.5), // Move upward
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward().then((_) => widget.onComplete());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Confetti particles (multiple positioned AnimatedOpacity widgets)
        FadeTransition(
          opacity: _fadeAnimation,
          child: CustomPaint(painter: ConfettiPainter()),
        ),
        // 💪 Emoji
        SlideTransition(
          position: _slideAnimation,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Text('💪', style: TextStyle(fontSize: 72)),
          ),
        ),
      ],
    );
  }
}
```

---

### R4: Offline Sync Strategy for Impulse Buys

**Decision**: Standard triple-datasource pattern (LocalDs + RemoteDs + SyncQueue)

**Rationale**:
- Aligns with Constitution Principle I (Offline-First Architecture)
- Proven pattern already used for transactions, wallets, subscriptions
- HiveSyncQueue ensures operations eventually reach Supabase when online
- No special sync logic needed — impulse buys have no dependencies on other entities

**Conflict Resolution**:
- Last-write-wins based on `updated_at` timestamp
- Conflicts unlikely (single user editing their own impulse list)
- If user edits same item on multiple devices: most recent edit wins

**Sync Queue Item Structure**:
```json
{
  "id": "uuid",
  "table": "impulse_buys",
  "operation": "insert" | "update" | "delete",
  "payload": { /* ImpulseBuyModel.toJson() */ },
  "created_at": "2026-02-24T10:00:00Z",
  "retry_count": 0
}
```

**Edge Cases**:
- User adds item offline, goes online before 30 days → syncs, countdown continues ✅
- User makes decision offline → queued, syncs when online, archive tab updates ✅
- User deletes item offline → soft delete queued, syncs when online ✅

**Error Handling Requirements**:
- Repository methods must wrap RemoteDs calls in try-catch
- On Supabase failure: log error with developer.log() and enqueue to SyncQueue
- On Hive failure: log error and show user-facing error message
- Network timeout: max 10 seconds, then fallback to offline mode
- Sync queue retry: max 3 attempts with exponential backoff

---

### R5: Color Transition Logic for Countdown

**Decision**: Calculate color based on elapsed days with discrete thresholds

**Rationale**:
- Clear visual feedback with 3 distinct phases (FR-006, FR-007, FR-008)
- No smooth gradient needed (discrete color changes are clearer)
- Simple conditional logic: if-else based on days_elapsed

**Color Mapping**:
```dart
Color getCountdownColor(int daysElapsed) {
  if (daysElapsed <= 7) {
    return AppColors.primary;       // Purple #6C63FF (early stage)
  } else if (daysElapsed <= 20) {
    return AppColors.accent;        // Amber #F59E0B (midpoint)
  } else {
    return AppColors.success;       // Green #10B981 (almost ready)
  }
}
```

**Progress Arc Fill**:
```dart
double getProgressPercentage(int daysElapsed) {
  return (daysElapsed / 30.0).clamp(0.0, 1.0); // 0% to 100%
}
```

**Alternatives Considered**:
1. **Smooth color interpolation** — Rejected: Less clear than discrete phases, adds complexity
2. **More than 3 colors** — Rejected: Violates simplicity, 3 phases are sufficient
3. **Animated color transitions** — Rejected: Unnecessary, user checks periodically not continuously

---

### R6: Decision Prompt Trigger Logic

**Decision**: Check days_remaining <= 0 in widget build, show prompt inline in card

**Rationale**:
- No push notifications needed (out of scope per spec assumptions)
- User opens app → sees expired items with glowing border
- Prompt appears directly on the card (no modal interruption)
- User can scroll through multiple expired items and decide on each

**Trigger Pattern**:
```dart
Widget build(BuildContext context) {
  final daysRemaining = decisionDate.difference(DateTime.now()).inDays;

  return AnimatedContainer(
    duration: Duration(milliseconds: 300),
    decoration: BoxDecoration(
      border: Border.all(
        color: daysRemaining <= 0
          ? AppColors.primary.withOpacity(0.6) // Glowing border
          : AppColors.divider,
        width: daysRemaining <= 0 ? 2.0 : 1.0,
      ),
      boxShadow: daysRemaining <= 0
        ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 20)]
        : null,
    ),
    child: Column(
      children: [
        // Item details
        if (daysRemaining <= 0) DecisionPrompt(item: item),
      ],
    ),
  );
}
```

**Alternatives Considered**:
1. **Background service with notifications** — Rejected: Out of scope, adds complexity
2. **Modal dialog on app open** — Rejected: Intrusive, user may not be ready to decide
3. **Separate expired items screen** — Rejected: Extra navigation, users prefer inline

---

### R7: Archive Tab State Management

**Decision**: Single provider with filtering for waiting/bought/resisted tabs

**Rationale**:
- Single source of truth: all items in one list
- Tab-specific filtering using computed providers
- No duplicate state or sync issues
- Efficient: filter happens in-memory, no extra network calls

**Provider Pattern**:
```dart
// Main provider
final impulseBuyProvider = AsyncNotifierProvider<ImpulseBuyNotifier, List<ImpulseBuyModel>>(
  () => ImpulseBuyNotifier(),
);

// Filtered providers
final waitingItemsProvider = Provider<List<ImpulseBuyModel>>((ref) {
  final items = ref.watch(impulseBuyProvider).valueOrNull ?? [];
  return items.where((i) => i.decision == ImpulseDecision.pending).toList();
});

final boughtItemsProvider = Provider<List<ImpulseBuyModel>>((ref) {
  final items = ref.watch(impulseBuyProvider).valueOrNull ?? [];
  return items.where((i) => i.decision == ImpulseDecision.bought).toList();
});

final resistedItemsProvider = Provider<List<ImpulseBuyModel>>((ref) {
  final items = ref.watch(impulseBuyProvider).valueOrNull ?? [];
  return items.where((i) => i.decision == ImpulseDecision.resisted).toList();
});

// Total savings calculation
final totalSavingsProvider = Provider<double>((ref) {
  final resistedItems = ref.watch(resistedItemsProvider);
  return resistedItems
    .where((i) => i.estimatedPrice != null)
    .fold(0.0, (sum, item) => sum + item.estimatedPrice!);
});
```

**Alternatives Considered**:
1. **Three separate providers** — Rejected: Duplicate state, sync complexity, violates DRY
2. **Database-level filtering** — Rejected: Offline-first requires local filtering anyway
3. **TabController with index-based logic** — Rejected: Less declarative than provider filtering

---

## Summary

All technical research complete. Key decisions:

1. ✅ **Countdown Timer**: StatefulWidget with Timer.periodic (5-minute updates)
2. ✅ **Date Arithmetic**: DateTime.add(Duration(days: 30)) with built-in edge case handling
3. ✅ **Celebration Animation**: Built-in Flutter animations (no external dependencies)
4. ✅ **Offline Sync**: Standard triple-datasource pattern (LocalDs + RemoteDs + SyncQueue)
5. ✅ **Color Transitions**: Discrete thresholds at 7 and 20 days
6. ✅ **Decision Prompt**: Inline card display with glowing border trigger
7. ✅ **Archive Tabs**: Single provider with filtered computed providers

**Next Step**: Phase 1 — Generate data-model.md, quickstart.md, and update agent context

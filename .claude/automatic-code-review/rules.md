# FlowSpend Code Review Rules

> These rules are enforced automatically after every Claude Code session.
> Customize them to match your project standards.

---

## Rule 1: Cairo Font Only

**No default or system fonts.** Every `TextStyle` must use `fontFamily: 'Cairo'` or reference `AppTextStyles`.

**Check for:**
- `TextStyle(` without `fontFamily: 'Cairo'`
- Usage of `Theme.of(context).textTheme` without Cairo override

**Exceptions:** None. Cairo is the only font allowed.

---

## Rule 2: No Hardcoded Arabic Strings

**All user-facing Arabic text must come from `AppStrings`.**

**Check for:**
- Arabic characters directly in widget `Text()` calls
- Arabic text in `hintText`, `labelText`, `title`, `subtitle` parameters

**Exceptions:** Test files, comments, documentation.

---

## Rule 3: No print() Statements

**Use `developer.log()` or a proper logger. Never `print()`.**

**Check for:**
- `print(` anywhere in `lib/` code
- `debugPrint(` (also forbidden — use `developer.log`)

**Exceptions:** None in production code.

---

## Rule 4: Dark Theme Only — Correct Colors

**All colors must come from `AppColors`. No hardcoded color values in widgets.**

**Check for:**
- `Color(0x` or `Colors.` in widget files
- `backgroundColor:`, `color:` with inline color values

**Exceptions:** `app_colors.dart` itself, test files.

---

## Rule 5: Offline-First Pattern

**Repository implementations must write to Hive first, then attempt Supabase.**

**Check for:**
- Repository methods that call `_remote` before `_local`
- Missing `try/catch` around remote calls with sync queue fallback
- Direct Supabase calls in UI/provider code (must go through repository)

**Exceptions:** Auth operations (login/signup must be online).

---

## Rule 6: No Direct Wallet Balance Updates

**Wallet balance is managed by database triggers. Never update it directly.**

**Check for:**
- `.update({'balance':` on wallets table
- `wallet.copyWith(balance:` followed by a save operation
- Any code that calculates and writes wallet balance

**Exceptions:** None. Always use transactions to change balances.

---

## Rule 7: Soft Delete Only

**Never hard delete transactions. Use `is_deleted = true`.**

**Check for:**
- `.delete()` on transactions table
- `DELETE FROM transactions` in raw SQL
- Missing `is_deleted` filter in transaction queries

**Exceptions:** Hive cache cleanup is allowed.

---

## Rule 8: Always Handle AsyncValue States

**Riverpod async providers must handle `loading`, `error`, and `data` states.**

**Check for:**
- `.when(` missing any of the three callbacks
- `.value!` or `.valueOrNull` without null handling
- Unhandled `AsyncError` states

**Exceptions:** Simple derived providers that can't fail.

---

## Rule 9: No BuildContext Across Async Gaps

**Never use `context` after an `await` without a `mounted` check.**

**Check for:**
- `await` followed by `Navigator`, `ScaffoldMessenger`, `showDialog`, or any context usage
- Missing `if (!mounted) return;` or `if (!context.mounted) return;`

**Exceptions:** Riverpod `ref.listen` callbacks (no context needed).

---

## Rule 10: No Logic in build()

**Widget `build()` methods must only describe UI. Business logic belongs in providers/notifiers.**

**Check for:**
- API calls inside `build()`
- Complex calculations inside `build()`
- `build()` methods longer than 80 lines

**Exceptions:** Simple conditional rendering, formatting display values.

---

## Review Procedure

For each file:

1. **Read the complete file** using the Read tool
2. **Check each rule above** systematically
3. **Report findings** using this format:

```
❌ FAIL

Violations:
1. [RULE NAME] - file.dart:42
   Issue: <specific violation>
   Fix: <concrete action>
```

If no violations:
```
✅ PASS — file meets all review rules.
```

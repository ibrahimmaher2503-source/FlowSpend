# Research: Supabase Client Singleton

**Branch**: `003-supabase-client` | **Date**: 2026-02-23

## R-001: Supabase Client Access Pattern

**Decision**: Use `Supabase.instance.client` to access the already-initialized
SupabaseClient singleton. Wrap it in a Riverpod `Provider` for dependency
injection into repositories and services.

**Rationale**: `supabase_flutter` initializes once via `Supabase.initialize()`
in `SupabaseConfig.init()` during app startup. After that,
`Supabase.instance.client` returns the singleton synchronously. A Riverpod
Provider makes this injectable and testable (can be overridden in tests).

**Alternatives considered**:
- Pass SupabaseClient through constructors manually — rejected: verbose, doesn't
  leverage Riverpod which is already the project's DI framework.
- Create a custom singleton class — rejected: `supabase_flutter` already manages
  the singleton; wrapping it adds no value.

---

## R-002: currentUserId Implementation

**Decision**: Access `Supabase.instance.client.auth.currentUser?.id` and throw
an `AppException` if null. Never return a nullable or empty string.

**Rationale**: Constitution Principle V requires every data operation to use
`auth.currentUser` for user_id. A throwing accessor ensures callers cannot
accidentally proceed with a null userId, which would bypass RLS policies.
The `AppException` type follows the existing error handling pattern in
`lib/core/errors/app_exception.dart`.

**Alternatives considered**:
- Return `String?` (nullable) — rejected: forces every caller to null-check,
  and a missed check would silently corrupt data with null user_id.
- Return empty string `''` — rejected: even worse; could pass RLS checks in
  some edge cases.

---

## R-003: Static Shortcut Pattern

**Decision**: Provide a top-level `supabase` getter that returns
`Supabase.instance.client`. This is a convenience for non-Riverpod contexts
(e.g., `main.dart` initialization, service classes not using ref).

**Rationale**: CLAUDE.md Section 22 shows direct Supabase query patterns using
a `supabase` variable. A top-level getter provides this ergonomic access.
Repositories should still prefer the Riverpod provider for testability.

**Alternatives considered**:
- Only provide the Riverpod provider — rejected: some initialization code (main.dart,
  config) runs before Riverpod container is available.
- Static method on a class — rejected: `SupabaseClientHelper.supabase` is verbose
  compared to a simple `supabase` getter.

---

## R-004: isAuthenticated Implementation

**Decision**: Check `Supabase.instance.client.auth.currentSession != null`.
Return a simple bool — no throwing, no side effects.

**Rationale**: This is a guard check used before operations that require auth.
It should be cheap, synchronous, and safe to call in any context. Checking
`currentSession` (not `currentUser`) is more reliable because a session implies
a valid auth state, while a user object could theoretically exist without an
active session.

**Alternatives considered**:
- Check `currentUser != null` — rejected: session is the canonical auth state
  indicator in Supabase.
- Make it async (validate token) — rejected: adds latency and network dependency
  for what should be an instant local check.

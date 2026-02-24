# Tasks: Supabase Client Singleton

**Input**: Design documents from `/specs/003-supabase-client/`
**Prerequisites**: plan.md (required), spec.md (required), research.md, data-model.md, quickstart.md

**Tests**: Not requested in this feature specification — omitted.

**Organization**: Both user stories (US1: backend access, US2: unauthenticated handling) are implemented in a single file. Tasks are combined since splitting a ~30-line file across phases would be artificial overhead.

## Phase 1: Implementation — Backend Client Access & Auth Safety (Priority: P1)

**Goal**: Provide centralized Supabase client accessor with Riverpod provider, user identity helper, and authentication check — all in one file

**Independent Test**: Import the module, call `supabase` to get a client, call `isAuthenticated`, and call `currentUserId` (should throw `AuthException` when unauthenticated).

### Implementation

- [x] T001 [US1/US2] Create `lib/data/supabase_client.dart`
  - Top-level `supabase` getter: returns `Supabase.instance.client`
  - Top-level `currentUserId` getter: returns `supabase.auth.currentUser!.id`, throws `AuthException` if `currentUser` is null
  - Top-level `isAuthenticated` getter: returns `supabase.auth.currentSession != null`
  - `supabaseClientProvider`: Riverpod `Provider<SupabaseClient>` returning `supabase`
  - Imports: `flutter_riverpod`, `supabase_flutter`, `AuthException` from `../core/errors/app_exception.dart`

**Checkpoint**: File created with all 4 accessors.

---

## Phase 2: Verification

**Purpose**: Confirm the module compiles and integrates cleanly

- [x] T002 Verify implementation
  - Run `flutter analyze lib/data/supabase_client.dart` — zero errors
  - Confirm imports resolve: `supabase_flutter`, `flutter_riverpod`, `app_exception.dart`
  - Confirm `AuthException` is used (not base `AppException` which is abstract)
  - Confirm no `service_role` key usage anywhere in the file

**Checkpoint**: Zero analysis errors, no security violations. Feature complete.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Phase 1 (Implementation)**: No dependencies — `supabase_flutter` and `flutter_riverpod` already in pubspec.yaml, `AppException`/`AuthException` already exists
- **Phase 2 (Verification)**: Depends on Phase 1

### Task Count

| Phase | Tasks | Parallel |
|-------|-------|----------|
| Implementation | 1 | — |
| Verification | 1 | — |
| **Total** | **2** | **0** |

---

## Notes

- This is intentionally minimal — a single ~30-line file with no dependencies to install or configure
- `AuthException` (not base `AppException`) is used because `AppException` is abstract
- The static `supabase` getter exists for non-Riverpod contexts (main.dart, services); repositories should prefer `supabaseClientProvider` for testability

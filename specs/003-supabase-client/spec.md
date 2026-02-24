# Feature Specification: Supabase Client Singleton

**Feature Branch**: `003-supabase-client`
**Created**: 2026-02-23
**Status**: Draft
**Input**: User description: "Supabase client singleton — SupabaseClientProvider: Riverpod provider exposing SupabaseClient. Helper methods: currentUserId → String, isAuthenticated → bool, supabase → SupabaseClient (static shortcut)."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Access backend services from any part of the app (Priority: P1)

A developer building a feature (e.g., transactions, wallets, analytics) needs
a consistent, centralized way to access the backend client. Instead of
initializing or locating the client in every file, they import a single
module and immediately have access to the backend connection, the current
user's identity, and authentication status.

**Why this priority**: Every feature that reads or writes remote data depends
on a centralized backend client. Without it, each feature would need to
independently locate and configure the connection, leading to duplication
and inconsistency.

**Independent Test**: Import the client module in any Dart file, call the
backend client accessor, and confirm it returns a valid, initialized
connection. Call the user identity accessor and confirm it returns the
authenticated user's unique identifier.

**Acceptance Scenarios**:

1. **Given** the app has been initialized with backend credentials, **When**
   any feature requests the backend client, **Then** it receives a valid,
   ready-to-use client instance without additional configuration.
2. **Given** a user is signed in, **When** a feature requests the current
   user identifier, **Then** it receives the correct unique ID string
   matching the authenticated session.
3. **Given** a user is signed in, **When** a feature checks authentication
   status, **Then** it returns true.

---

### User Story 2 - Safely handle unauthenticated state (Priority: P1)

A developer needs to check whether a user is authenticated before making
requests that require a user identity. When no user is signed in, requesting
the user identifier must fail clearly and predictably rather than returning
null or an empty string that could silently corrupt data.

**Why this priority**: The app enforces row-level security where every data
operation requires a valid user identity. Silently proceeding without a user
ID would violate security policy and cause data integrity issues.

**Independent Test**: Without signing in, call the authentication check and
confirm it returns false. Call the user identity accessor and confirm it
raises a clear, catchable error rather than returning an empty or null value.

**Acceptance Scenarios**:

1. **Given** no user is signed in, **When** a feature checks authentication
   status, **Then** it returns false.
2. **Given** no user is signed in, **When** a feature requests the current
   user identifier, **Then** the system raises a descriptive error indicating
   no authenticated session exists.
3. **Given** a user signs out mid-session, **When** a feature checks
   authentication status immediately after, **Then** it returns false.

---

### Edge Cases

- What happens when the backend service has not been initialized yet (app
  startup race condition) and a feature requests the client?
- How does the system behave when the user's session token expires while the
  app is in the foreground?
- What happens when the app resumes from background and the session has been
  invalidated?

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST provide a single, centralized accessor for the
  backend client that all features use — no feature should create its own
  client instance.
- **FR-002**: System MUST expose the current authenticated user's unique
  identifier as a String, available to any feature that needs to scope data
  to the current user.
- **FR-003**: System MUST expose an authentication status check (boolean)
  that returns true when a valid user session exists and false otherwise.
- **FR-004**: System MUST raise a clear, catchable error when a feature
  requests the user identifier while no user is authenticated — silent
  null/empty returns are forbidden.
- **FR-005**: System MUST provide a convenient static shortcut to access the
  backend client without requiring dependency injection context, for use in
  configuration and initialization code.
- **FR-006**: The backend client accessor MUST be compatible with the
  project's state management system so features can declare a dependency
  and receive the client through standard injection patterns.

## Assumptions

- The backend service is initialized exactly once during app startup, before
  any feature accesses the client. Race conditions during startup are handled
  by the app's initialization sequence, not by this module.
- Session token refresh is handled automatically by the backend SDK — this
  module does not implement custom token refresh logic.
- The user identifier corresponds to the unique ID from the authentication
  system (UUID format), consistent with the `user_id` field used across all
  data tables for row-level security.
- The static shortcut provides synchronous access to an already-initialized
  client — it does not perform lazy initialization.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of backend data operations across the app use the
  centralized client accessor — no feature creates its own client instance.
- **SC-002**: User identity is available within 1 millisecond of request —
  no async lookup or network call required.
- **SC-003**: Authentication status check correctly reflects the current
  session state with zero false positives (never reports authenticated when
  no session exists).
- **SC-004**: The module compiles without errors and introduces zero
  regressions to the existing codebase.

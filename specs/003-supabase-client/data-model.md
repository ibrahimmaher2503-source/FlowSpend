# Data Model: Supabase Client Singleton

**Branch**: `003-supabase-client` | **Date**: 2026-02-23

## Overview

This feature has no custom data entities. It exposes the existing SupabaseClient
singleton and authentication state through a Riverpod provider and helper
accessors.

## Exposed Accessors

### supabaseClientProvider (Riverpod Provider)

Returns the initialized `SupabaseClient` instance for dependency injection.

- **Type**: Riverpod `Provider<SupabaseClient>`
- **Consumed by**: Repository implementations, service classes
- **Override**: Can be overridden in tests with a mock client

### supabase (static getter)

Top-level convenience getter returning `SupabaseClient`.

- **Type**: `SupabaseClient` (synchronous)
- **Consumed by**: `main.dart`, configuration code, non-Riverpod contexts

### currentUserId

Returns the authenticated user's UUID string.

- **Type**: `String` (non-nullable)
- **Throws**: `AppException` when no user is authenticated
- **Maps to**: `auth.currentUser.id` — the `user_id` used across all RLS-protected tables

### isAuthenticated

Returns whether a valid user session exists.

- **Type**: `bool`
- **Returns**: `true` if `currentSession != null`, `false` otherwise
- **Side effects**: None — pure read-only check

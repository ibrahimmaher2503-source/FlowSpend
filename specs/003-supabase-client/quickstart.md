# Quickstart: Supabase Client Singleton

**Branch**: `003-supabase-client` | **Date**: 2026-02-23

## Prerequisites

- Flutter SDK ^3.5.0 installed
- Dependencies: supabase_flutter ^2.12.0, flutter_riverpod ^3.2.1
- `SupabaseConfig.init()` called during app startup (already exists)
- `AppException` class exists at `lib/core/errors/app_exception.dart`

## Implementation Order

### Step 1: Create `lib/data/supabase_client.dart`

Single file containing:
1. Top-level `supabase` getter
2. Top-level `currentUserId` getter (throws if unauthenticated)
3. Top-level `isAuthenticated` getter
4. `supabaseClientProvider` Riverpod provider

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/errors/app_exception.dart';

/// Convenience accessor for the Supabase client singleton.
SupabaseClient get supabase => Supabase.instance.client;

/// Returns the current authenticated user's ID.
/// Throws [AppException] if no user is authenticated.
String get currentUserId {
  final user = supabase.auth.currentUser;
  if (user == null) {
    throw AppException('No authenticated user');
  }
  return user.id;
}

/// Returns true if a valid user session exists.
bool get isAuthenticated => supabase.auth.currentSession != null;

/// Riverpod provider exposing the Supabase client for DI.
final supabaseClientProvider = Provider<SupabaseClient>(
  (ref) => supabase,
);
```

### Step 2: Verify

1. Run `flutter analyze lib/data/supabase_client.dart` — zero errors
2. Verify imports resolve correctly (supabase_flutter, flutter_riverpod, app_exception)
3. Confirm no service_role key usage

## Usage Patterns

### In repositories (via Riverpod)

```dart
class TransactionRepositoryImpl implements TransactionRepository {
  final SupabaseClient _client;

  TransactionRepositoryImpl(Ref ref)
    : _client = ref.read(supabaseClientProvider);

  Future<List<TransactionModel>> getAll() async {
    final data = await _client
      .from('transactions')
      .select()
      .eq('user_id', currentUserId);
    // ...
  }
}
```

### In non-Riverpod contexts (static)

```dart
// Direct usage (e.g., in services or config)
final response = await supabase
  .from('transactions')
  .select()
  .eq('user_id', currentUserId);
```

### Auth guard

```dart
if (!isAuthenticated) {
  // redirect to login
}
```

## Validation Checklist

- [ ] File exists at `lib/data/supabase_client.dart`
- [ ] `supabase` getter returns `SupabaseClient`
- [ ] `currentUserId` throws `AppException` when unauthenticated
- [ ] `currentUserId` returns valid UUID string when authenticated
- [ ] `isAuthenticated` returns `false` when no session
- [ ] `isAuthenticated` returns `true` when session exists
- [ ] `supabaseClientProvider` is a `Provider<SupabaseClient>`
- [ ] No service_role key imported or referenced
- [ ] `flutter analyze` reports zero errors

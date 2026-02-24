import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/biometric_service.dart';

/// State for biometric lock feature.
class BiometricState {
  final bool isEnabled;
  final bool isLocked;
  final Duration lockDelay;

  const BiometricState({
    this.isEnabled = false,
    this.isLocked = false,
    this.lockDelay = const Duration(minutes: 5),
  });

  BiometricState copyWith({
    bool? isEnabled,
    bool? isLocked,
    Duration? lockDelay,
  }) {
    return BiometricState(
      isEnabled: isEnabled ?? this.isEnabled,
      isLocked: isLocked ?? this.isLocked,
      lockDelay: lockDelay ?? this.lockDelay,
    );
  }
}

/// Notifier managing biometric lock state and interactions.
class BiometricNotifier extends Notifier<BiometricState> {
  late final BiometricService _service;

  @override
  BiometricState build() {
    _service = ref.watch(biometricServiceProvider);
    return BiometricState(
      isEnabled: _service.isEnabled,
    );
  }

  /// Enable biometric lock.
  Future<void> enable() async {
    await _service.setEnabled(true);
    state = state.copyWith(isEnabled: true);
  }

  /// Disable biometric lock.
  Future<void> disable() async {
    await _service.setEnabled(false);
    state = state.copyWith(isEnabled: false);
  }

  /// Check if app should show lock screen (called on resume).
  void checkLock() {
    if (!state.isEnabled) return;
    final shouldLock = _service.shouldLock(lockDelay: state.lockDelay);
    state = state.copyWith(isLocked: shouldLock);
  }

  /// Record user activity (called on pause).
  void recordActivity() {
    _service.recordActivity();
  }

  /// Unlock after successful biometric auth.
  void unlock() {
    _service.recordActivity();
    state = state.copyWith(isLocked: false);
  }

  /// Set lock delay preference.
  void setLockDelay(Duration delay) {
    state = state.copyWith(lockDelay: delay);
  }
}

final biometricProvider =
    NotifierProvider<BiometricNotifier, BiometricState>(() {
  return BiometricNotifier();
});

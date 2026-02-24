import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/config/hive_config.dart';

/// Biometric lock service — fingerprint/face + auto-lock timer.
///
/// Uses Hive settings box for persistence. The actual local_auth
/// integration is wrapped so the rest of the app doesn't import it directly.
class BiometricService {
  static const _enabledKey = 'biometric_enabled';
  static const _lastActiveKey = 'last_active_time';

  /// Whether the user has enabled biometric lock.
  bool get isEnabled {
    final box = Hive.box(HiveConfig.settingsBox);
    return box.get(_enabledKey, defaultValue: false) as bool;
  }

  /// Enable or disable biometric lock.
  Future<void> setEnabled(bool enabled) async {
    final box = Hive.box(HiveConfig.settingsBox);
    await box.put(_enabledKey, enabled);
  }

  /// Prompt the user to authenticate via biometrics.
  /// TODO: integrate `local_auth` package when added to pubspec.yaml
  Future<bool> authenticate() async {
    // Stub — will be replaced with actual local_auth call
    return true;
  }

  /// Record the current time as the last user activity.
  void recordActivity() {
    final box = Hive.box(HiveConfig.settingsBox);
    box.put(_lastActiveKey, DateTime.now().millisecondsSinceEpoch);
  }

  /// Check if the app should be locked based on inactivity.
  bool shouldLock({Duration lockDelay = const Duration(minutes: 5)}) {
    final box = Hive.box(HiveConfig.settingsBox);
    final lastActive = box.get(_lastActiveKey, defaultValue: 0) as int;
    if (lastActive == 0) return false;
    return DateTime.now().millisecondsSinceEpoch - lastActive >
        lockDelay.inMilliseconds;
  }
}

final biometricServiceProvider = Provider<BiometricService>((ref) {
  return BiometricService();
});

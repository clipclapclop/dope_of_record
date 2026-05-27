import 'package:shared_preferences/shared_preferences.dart';

import 'db/tables/enums.dart';

/// Thin wrapper over SharedPreferences. Initialize once at app start via
/// [AppPreferences.init]. All getters/setters are sync after init.
class AppPreferences {
  static late SharedPreferences _prefs;

  static const _kUnitsMetric = 'unitsMetric';
  static const _kClickUnitDefault = 'clickUnitDefault';
  static const _kThemeMode = 'themeMode';
  static const _kLastActiveLoadoutId = 'lastActiveLoadoutId';
  static const _kActiveSessionId = 'activeSessionId';
  static const _kHasSeenWelcome = 'hasSeenWelcome';

  // ── Backup keys (used by the SAF-backed backup port) ───────────────────────
  static const _kBackupEnabled = 'backupEnabled';
  static const _kAutoBackupEnabled = 'autoBackupEnabled';
  static const _kBackupDirectoryPath = 'backupDirectoryPath';
  static const _kLastBackupTimestamp = 'lastBackupTimestamp';
  static const _kLastBackupError = 'lastBackupError';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ── Units & display ────────────────────────────────────────────────────────
  static bool getUnitsMetric() => _prefs.getBool(_kUnitsMetric) ?? false;
  static Future<void> setUnitsMetric(bool v) =>
      _prefs.setBool(_kUnitsMetric, v);

  static ClickUnit getClickUnitDefault() {
    final s = _prefs.getString(_kClickUnitDefault);
    return s == null ? ClickUnit.mil : ClickUnit.values.byName(s);
  }

  static Future<void> setClickUnitDefault(ClickUnit u) =>
      _prefs.setString(_kClickUnitDefault, u.name);

  /// 'system' | 'light' | 'dark'. Defaults to 'dark'.
  static String getThemeMode() => _prefs.getString(_kThemeMode) ?? 'dark';
  static Future<void> setThemeMode(String mode) =>
      _prefs.setString(_kThemeMode, mode);

  // ── Active state pointers ──────────────────────────────────────────────────
  static int? getLastActiveLoadoutId() => _prefs.getInt(_kLastActiveLoadoutId);
  static Future<void> setLastActiveLoadoutId(int? id) async {
    if (id == null) {
      await _prefs.remove(_kLastActiveLoadoutId);
    } else {
      await _prefs.setInt(_kLastActiveLoadoutId, id);
    }
  }

  static int? getActiveSessionId() => _prefs.getInt(_kActiveSessionId);
  static Future<void> setActiveSessionId(int? id) async {
    if (id == null) {
      await _prefs.remove(_kActiveSessionId);
    } else {
      await _prefs.setInt(_kActiveSessionId, id);
    }
  }

  static bool hasSeenWelcome() => _prefs.getBool(_kHasSeenWelcome) ?? false;
  static Future<void> setHasSeenWelcome(bool v) =>
      _prefs.setBool(_kHasSeenWelcome, v);

  // ── Backup ─────────────────────────────────────────────────────────────────
  static bool getBackupEnabled() => _prefs.getBool(_kBackupEnabled) ?? false;
  static Future<void> setBackupEnabled(bool v) =>
      _prefs.setBool(_kBackupEnabled, v);

  static bool getAutoBackupEnabled() =>
      _prefs.getBool(_kAutoBackupEnabled) ?? false;
  static Future<void> setAutoBackupEnabled(bool v) =>
      _prefs.setBool(_kAutoBackupEnabled, v);

  static String? getBackupDirectoryPath() =>
      _prefs.getString(_kBackupDirectoryPath);
  static Future<void> setBackupDirectoryPath(String path) =>
      _prefs.setString(_kBackupDirectoryPath, path);

  static DateTime? getLastBackupTimestamp() {
    final ms = _prefs.getInt(_kLastBackupTimestamp);
    return ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
  }

  static Future<void> setLastBackupTimestamp(DateTime ts) =>
      _prefs.setInt(_kLastBackupTimestamp, ts.millisecondsSinceEpoch);

  static String? getLastBackupError() => _prefs.getString(_kLastBackupError);
  static Future<void> setLastBackupError(String? err) async {
    if (err == null) {
      await _prefs.remove(_kLastBackupError);
    } else {
      await _prefs.setString(_kLastBackupError, err);
    }
  }
}

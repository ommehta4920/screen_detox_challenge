import 'package:hive_flutter/hive_flutter.dart';

class StorageService {
  static final _box = Hive.box('detoxBox');

  // ---------- GETTERS ----------
  static int get totalMinutes => _box.get('totalMinutes', defaultValue: 0);
  static int get currentStreak => _box.get('currentStreak', defaultValue: 0);
  static int get longestStreak => _box.get('longestStreak', defaultValue: 0);

  static Map<String, int> get dailyMinutes =>
      Map<String, int>.from(_box.get('dailyMinutes', defaultValue: {}));

  // ---------- SUCCESS ----------
  static void challengeSuccess(int minutes) {
    final todayKey = _todayKey();

    // Update total
    _box.put('totalMinutes', totalMinutes + minutes);

    // Update daily minutes
    final updatedDaily = dailyMinutes;
    updatedDaily[todayKey] = (updatedDaily[todayKey] ?? 0) + minutes;
    _box.put('dailyMinutes', updatedDaily);

    // Update streak
    _updateStreak(todayKey);
  }

  // ---------- STREAK LOGIC ----------
  static void _updateStreak(String todayKey) {
    final lastDay = _box.get('lastDay');

    if (lastDay == _yesterdayKey()) {
      _box.put('currentStreak', currentStreak + 1);
    } else if (lastDay != todayKey) {
      _box.put('currentStreak', 1);
    }

    if (currentStreak > longestStreak) {
      _box.put('longestStreak', currentStreak);
    }

    _box.put('lastDay', todayKey);
  }

  // ---------- DATE HELPERS ----------
  static String _todayKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month}-${now.day}';
  }

  static String _yesterdayKey() {
    final y = DateTime.now().subtract(const Duration(days: 1));
    return '${y.year}-${y.month}-${y.day}';
  }
}

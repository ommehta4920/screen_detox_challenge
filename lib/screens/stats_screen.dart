import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_heatmap_calendar/flutter_heatmap_calendar.dart';

import '../services/storage_service.dart';

// ---- SAME THEME AS HOME SCREEN ----
const _kPrimaryColor = Color(0xFF4D7C8A);
const _kPrimaryTextColor = Color(0xFF1F2933);
const _kSecondaryTextColor = Color(0xFF6B7280);
const _kBorderColor = Color(0xFFE0ECE8);
const _kBackgroundStart = Color(0xFFF6FBF8);
const _kBackgroundEnd = Color(0xFFFDFCFB);

// ---- HEADER GRADIENT (MATCH HOME SCREEN) ----
const _kHeaderGradientStart = Color(0xFF0F2027);
const _kHeaderGradientMid = Color(0xFF203A43);
const _kHeaderGradientEnd = Color(0xFF2C5364);

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('detoxBox');
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        title: const Text(
          'Your Progress',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                _kHeaderGradientStart,
                _kHeaderGradientMid,
                _kHeaderGradientEnd,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [_kBackgroundStart, _kBackgroundEnd],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: ValueListenableBuilder(
            valueListenable: box.listenable(),
            builder: (_, __, ___) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const Spacer(flex: 1),

                    // ---------- STATS ROW ----------
                    Row(
                      children: [
                        Expanded(
                          child: _statTile(
                            icon: Icons.local_fire_department,
                            value: '${StorageService.currentStreak}',
                            label: 'Current',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _statTile(
                            icon: Icons.emoji_events,
                            value: '${StorageService.longestStreak}',
                            label: 'Best',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _statTile(
                            icon: Icons.timer_outlined,
                            value: '${StorageService.totalMinutes}',
                            label: 'Minutes',
                          ),
                        ),
                      ],
                    ),

                    const Spacer(flex: 2),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Focus Calendar',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: _kPrimaryTextColor,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // -------- CALENDAR --------
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: _kBorderColor),
                      ),
                      child: HeatMap(
                        startDate:
                        DateTime.now().subtract(const Duration(days: 90)),
                        endDate: DateTime.now(),
                        datasets: _buildHeatMapData(),
                        colorMode: ColorMode.color,
                        showText: true,
                        scrollable: true,
                        size: 30,
                        textColor: _kPrimaryTextColor,
                        defaultColor: const Color(0xFFF3F6F5),
                        colorsets: const {
                          1: Color(0xFFD7ECE7),
                          30: Color(0xFFB8DAD4),
                          60: Color(0xFF8FBFC0),
                        },
                      ),
                    ),

                    const Spacer(flex: 2),

                    // ---------- MOTIVATION ----------
                    Text(
                      'Keep going 🌱',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: _kPrimaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Consistency matters more than intensity.\nEvery calm day counts.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: _kSecondaryTextColor,
                        height: 1.3,
                      ),
                    ),

                    const Spacer(flex: 1),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // ---------------- STAT TILE ----------------

  Widget _statTile({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _kBorderColor),
      ),
      child: Column(
        children: [
          Icon(icon, color: _kPrimaryColor, size: 26),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: _kPrimaryTextColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: _kSecondaryTextColor,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- HEATMAP DATA ----------------

  static Map<DateTime, int> _buildHeatMapData() {
    final map = <DateTime, int>{};

    StorageService.dailyMinutes.forEach((key, value) {
      final parts = key.split('-');
      final date = DateTime(
        int.parse(parts[0]),
        int.parse(parts[1]),
        int.parse(parts[2]),
      );

      if (value > 0) {
        map[date] = value;
      }
    });

    return map;
  }
}

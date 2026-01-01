import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../services/storage_service.dart';
import '../data/quotes.dart';
import 'stats_screen.dart';

// ---- SAME THEME AS HOME SCREEN ----
const _kPrimaryColor = Color(0xFF4D7C8A);
const _kPrimaryTextColor = Color(0xFF1F2933);
const _kSecondaryTextColor = Color(0xFF6B7280);
const _kBackgroundStart = Color(0xFFF6FBF8);
const _kBackgroundEnd = Color(0xFFFDFCFB);

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final randomQuote = quotes[Random().nextInt(quotes.length)];
    final theme = Theme.of(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [_kBackgroundStart, _kBackgroundEnd],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  /// 🎊 Confetti (kept)
                  SizedBox(
                    height: 180,
                    child: Lottie.asset(
                      'assets/Confetti.json',
                      repeat: true,
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// 🏆 Trophy
                  const Icon(
                    Icons.emoji_events_rounded,
                    size: 80,
                    color: _kPrimaryColor,
                  ),

                  const SizedBox(height: 20),

                  /// 🎉 Title
                  Text(
                    'Challenge Completed',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: _kPrimaryTextColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// 🔥 Streak
                  Text(
                    '🔥 ${StorageService.currentStreak} day streak',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: _kSecondaryTextColor,
                    ),
                  ),

                  const SizedBox(height: 6),

                  /// ⏱ Time
                  Text(
                    '⏱ ${StorageService.totalMinutes} minutes screen-free',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: _kSecondaryTextColor,
                    ),
                  ),

                  const SizedBox(height: 28),

                  /// 💬 Quote Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Text(
                      '“$randomQuote”',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontStyle: FontStyle.italic,
                        height: 1.4,
                        color: _kPrimaryTextColor,
                      ),
                    ),
                  ),

                  const SizedBox(height: 36),

                  /// 🔙 Back to Home (Primary)
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _kPrimaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 2,
                      ),
                      onPressed: () {
                        Navigator.popUntil(
                          context,
                              (route) => route.isFirst,
                        );
                      },
                      child: const Text(
                        'Back to Home',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  /// 📊 View Stats (Secondary)
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: _kPrimaryColor.withOpacity(0.4),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        foregroundColor: _kPrimaryColor,
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const StatsScreen(),
                          ),
                        );
                      },
                      child: const Text('View Stats'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

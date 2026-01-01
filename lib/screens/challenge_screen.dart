import 'dart:async';
import 'package:flutter/material.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'success_screen.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart';

// ---- SAME THEME AS HOME SCREEN ----
const _kPrimaryColor = Color(0xFF4D7C8A);
const _kPrimaryTextColor = Color(0xFF1F2933);
const _kSecondaryTextColor = Color(0xFF6B7280);
const _kBackgroundStart = Color(0xFFF6FBF8);
const _kBackgroundEnd = Color(0xFFFDFCFB);

// ---- HEADER GRADIENT (MATCH HOME SCREEN) ----
const _kHeaderGradientStart = Color(0xFF0F2027);
const _kHeaderGradientMid = Color(0xFF203A43);
const _kHeaderGradientEnd = Color(0xFF2C5364);

class ChallengeScreen extends StatefulWidget {
  final int durationMinutes;

  const ChallengeScreen({super.key, required this.durationMinutes});

  @override
  State<ChallengeScreen> createState() => _ChallengeScreenState();
}

class _ChallengeScreenState extends State<ChallengeScreen>
    with WidgetsBindingObserver {
  late int totalSeconds;
  late int remainingSeconds;
  Timer? timer;

  bool challengeCompleted = false;
  bool isPaused = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // 🔒 Keep screen awake
    WakelockPlus.enable();

    totalSeconds = widget.durationMinutes * 60;
    remainingSeconds = totalSeconds;

    startTimer();
  }

  // ---------------- TIMER ----------------

  void startTimer() {
    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || isPaused) return;

      setState(() => remainingSeconds--);

      if (remainingSeconds <= 0) {
        challengeCompleted = true;
        timer.cancel();
        _finishChallenge();
      }
    });
  }

  void _finishChallenge() {
    // 🔓 Allow screen to sleep
    WakelockPlus.disable();

    StorageService.challengeSuccess(widget.durationMinutes);
    NotificationService.showSuccess();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const SuccessScreen()),
    );
  }

  // ---------------- LIFECYCLE ----------------

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      isPaused = true;
    }

    if (state == AppLifecycleState.resumed && !challengeCompleted) {
      isPaused = false;
    }
  }

  // ---------------- BACK BUTTON ----------------

  Future<bool> _onWillPop() async {
    final shouldQuit = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Quit Challenge?'),
          content: const Text(
            'If you quit now, this session will not be counted.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Continue'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Quit'),
            ),
          ],
        );
      },
    );

    if (shouldQuit == true) {
      timer?.cancel();
      WakelockPlus.disable();
      return true;
    }

    return false;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    timer?.cancel();
    WakelockPlus.disable();
    super.dispose();
  }

  // ---------------- UI ----------------

  String formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final sec = seconds % 60;
    return '$minutes:${sec.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = remainingSeconds / totalSeconds;

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          title: const Text(
            'Focus Mode',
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 220,
                    width: 220,
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 12,
                      backgroundColor: _kPrimaryColor.withOpacity(0.15),
                      valueColor:
                      const AlwaysStoppedAnimation(_kPrimaryColor),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    formatTime(remainingSeconds),
                    style: theme.textTheme.displaySmall?.copyWith(
                      color: _kPrimaryTextColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 44,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Stay Focused',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: _kPrimaryTextColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Put your phone down and breathe.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: _kSecondaryTextColor,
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

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:package_info_plus/package_info_plus.dart';

// ---- SAME THEME AS HOME SCREEN ----
const _kPrimaryColor = Color(0xFF4D7C8A);
const _kPrimaryTextColor = Color(0xFF1F2933);
const _kSecondaryTextColor = Color(0xFF6B7280);
const _kBackgroundStart = Color(0xFFF6FBF8);
const _kBackgroundEnd = Color(0xFFFDFCFB);
const _kCardBorder = Color(0xFFE0ECE8);

// ---- HEADER GRADIENT (MATCH HOME SCREEN) ----
const _kHeaderGradientStart = Color(0xFF0F2027);
const _kHeaderGradientMid = Color(0xFF203A43);
const _kHeaderGradientEnd = Color(0xFF2C5364);

// ---- DARK DIALOG THEME ----
const _kDialogBackground = Color(0xFF1E2933);

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      // ---------- HEADER (MATCH HOME SCREEN) ----------
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        title: const Text(
          'Settings',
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
          top: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 100, 20, 24),
            children: [
              _settingsCard(
                context,
                icon: Icons.info_outline,
                title: 'App Version',
                onTap: () => _showAppInfo(context),
              ),
              const SizedBox(height: 14),

              _settingsCard(
                context,
                icon: Icons.notifications_none,
                title: 'Daily Reminder',
                onTap: () => _comingSoon(context),
              ),
              const SizedBox(height: 14),

              _settingsCard(
                context,
                icon: Icons.dark_mode_outlined,
                title: 'Dark Mode',
                onTap: () => _comingSoon(context),
              ),
              const SizedBox(height: 14),

              _settingsCard(
                context,
                icon: Icons.star_border,
                title: 'Rate & Feedback',
                onTap: () => _comingSoon(context),
              ),
              const SizedBox(height: 14),

              _settingsCard(
                context,
                icon: Icons.restart_alt,
                title: 'Reset Progress',
                isDestructive: true,
                onTap: () => _confirmReset(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- HOME-STYLE CARD TILE ----------------

  Widget _settingsCard(
      BuildContext context, {
        required IconData icon,
        required String title,
        required VoidCallback onTap,
        bool isDestructive = false,
      }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _kCardBorder),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 26,
              color: isDestructive ? Colors.redAccent : _kPrimaryColor,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color:
                  isDestructive ? Colors.redAccent : _kPrimaryTextColor,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFF9CA3AF),
              size: 26,
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- COMING SOON ----------------

  void _comingSoon(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: _kDialogBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        title: const Text(
          'Coming Soon',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        content: const Text(
          'This feature is under development.\nStay tuned for updates!',
          style: TextStyle(color: Colors.white70, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // ---------------- APP INFO ----------------

  Future<void> _showAppInfo(BuildContext context) async {
    final info = await PackageInfo.fromPlatform();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: _kDialogBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        title: const Text('App Information',
            style: TextStyle(color: Colors.white)),
        content: Text(
          'App Name: ${info.appName}\n'
              'Version: ${info.version}\n'
              'Build: ${info.buildNumber}\n\n'
              'Screen Detox Challenge\nBuild better focus every day.',
          style: const TextStyle(color: Colors.white70, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // ---------------- RESET PROGRESS ----------------

  Future<void> _confirmReset(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: _kDialogBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        title:
        const Text('Reset Progress?', style: TextStyle(color: Colors.white)),
        content: const Text(
          'This will permanently delete all your stats and streaks.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child:
            const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _kPrimaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final box = Hive.box('detoxBox');
      await box.clear();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Progress reset successfully')),
        );
      }
    }
  }
}

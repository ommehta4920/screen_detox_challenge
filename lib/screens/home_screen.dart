import 'package:flutter/material.dart';
import 'challenge_screen.dart';

// Calm palette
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

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const int _minCustomMinutes = 1;
  static const int _maxCustomMinutes = 180;

  void _startChallenge(BuildContext context, int minutes) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ChallengeScreen(durationMinutes: minutes),
      ),
    );
  }

  void _showCustomChallengeDialog(BuildContext context) {
    final controller = TextEditingController();
    String? errorText;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF1E2933),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: const Text(
                'Custom focus session',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Choose how many minutes you want to stay off your screen.',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: 'Duration (minutes)',
                      labelStyle: const TextStyle(color: Colors.white70),
                      errorText: errorText,
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white24),
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white54),
                      ),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel',
                      style: TextStyle(color: Colors.white70)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kPrimaryColor,
                  ),
                  onPressed: () {
                    final input = int.tryParse(controller.text.trim());
                    if (input == null ||
                        input < _minCustomMinutes ||
                        input > _maxCustomMinutes) {
                      setState(() {
                        errorText =
                        'Enter $_minCustomMinutes–$_maxCustomMinutes';
                      });
                      return;
                    }
                    Navigator.pop(dialogContext);
                    _startChallenge(context, input);
                  },
                  child: const Text('Start'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        title: const Text(
          'Screen Detox',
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
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _kPrimaryColor.withOpacity(0.1),
                        ),
                        child: const Icon(
                          Icons.self_improvement,
                          color: _kPrimaryColor,
                          size: 36,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Take a mindful break',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: _kPrimaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Choose how long you want to disconnect',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: _kSecondaryTextColor,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // Sessions grid
                  GridView.count(
                    shrinkWrap: true,
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 1.15,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _GridSessionCard(
                        label: '1 min',
                        subtitle: 'Quick reset',
                        onTap: () => _startChallenge(context, 1),
                      ),
                      _GridSessionCard(
                        label: '30 min',
                        subtitle: 'Recharge',
                        onTap: () => _startChallenge(context, 30),
                      ),
                      _GridSessionCard(
                        label: '1 hour',
                        subtitle: 'Deep focus',
                        onTap: () => _startChallenge(context, 60),
                      ),
                      _GridSessionCard(
                        label: '2 hours',
                        subtitle: 'Full detox',
                        onTap: () => _startChallenge(context, 120),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Custom session (same tile style)
                  _CustomSessionCard(
                    onTap: () => _showCustomChallengeDialog(context),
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

// ---------------- GRID CARD ----------------

class _GridSessionCard extends StatelessWidget {
  final String label;
  final String subtitle;
  final VoidCallback onTap;

  const _GridSessionCard({
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _kBorderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.timer_outlined,
                  color: _kPrimaryColor, size: 26),
              const SizedBox(height: 10),
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: _kPrimaryTextColor,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13,
                  color: _kSecondaryTextColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- CUSTOM SESSION ----------------
class _CustomSessionCard extends StatelessWidget {
  final VoidCallback onTap;

  const _CustomSessionCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _kBorderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(
          vertical: 18,   // ⬆ increased from 14
          horizontal: 20, // ⬆ increased from 16
        ),
        child: Row(
          children: const [
            Icon(Icons.edit, color: _kPrimaryColor),
            SizedBox(width: 14),
            Expanded(
              child: Text(
                'Create custom session',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: _kPrimaryTextColor,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFF9CA3AF),
            ),
          ],
        ),
      ),
    );
  }
}


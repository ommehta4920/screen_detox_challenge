import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/main_shell.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Hive.openBox('detoxBox');
  await NotificationService.init();

  runApp(const ScreenDetoxChallenge());
}

class ScreenDetoxChallenge extends StatelessWidget {
  const ScreenDetoxChallenge({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Screen Detox Challenge',

      // Calm light & dark themes
      themeMode: ThemeMode.system,
      theme: _buildLightTheme(),
      darkTheme: _buildDarkTheme(),

      home: const MainShell(),
    );
  }
}

// ------------ THEMES ------------

ThemeData _buildLightTheme() {
  const primary = Color(0xFF4D7C8A); // muted teal-blue
  const background = Color(0xFFF6FBF8); // very light, calm
  const surface = Colors.white;
  const textPrimary = Color(0xFF1F2933);
  const textSecondary = Color(0xFF6B7280);

  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
  );

  final colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: Colors.white,
    secondary: const Color(0xFF8FB6B1),
    onSecondary: Colors.white,
    error: Colors.redAccent,
    onError: Colors.white,
    background: background,
    onBackground: textPrimary,
    surface: surface,
    onSurface: textPrimary,
  );

  return base.copyWith(
    colorScheme: colorScheme,
    scaffoldBackgroundColor: background,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      foregroundColor: textPrimary,
    ),
    textTheme: GoogleFonts.nunitoTextTheme(base.textTheme).apply(
      bodyColor: textPrimary,
      displayColor: textPrimary,
    ),
    dialogTheme: DialogThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );
}

ThemeData _buildDarkTheme() {
  const primary = Color(0xFF86B1BD); // softer teal for dark mode
  const background = Color(0xFF0F172A); // deep navy/grey
  const surface = Color(0xFF111827);
  const textPrimary = Color(0xFFF9FAFB);
  const textSecondary = Color(0xFF9CA3AF);

  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
  );

  final colorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: primary,
    onPrimary: Colors.black,
    secondary: const Color(0xFF4B8A8F),
    onSecondary: Colors.white,
    error: Colors.redAccent,
    onError: Colors.black,
    background: background,
    onBackground: textPrimary,
    surface: surface,
    onSurface: textPrimary,
  );

  return base.copyWith(
    colorScheme: colorScheme,
    scaffoldBackgroundColor: background,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      foregroundColor: textPrimary,
    ),
    textTheme: base.textTheme.apply(
      bodyColor: textPrimary,
      displayColor: textPrimary,
    ),
    dialogTheme: DialogThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );
}
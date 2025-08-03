import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/cupertino.dart';
import 'theme/app_theme.dart';
import 'screens/home_dashboard_screen.dart';
import 'screens/journal_screen.dart';
import 'screens/medication_tracker_screen.dart';
import 'screens/insights_screen.dart';
import 'screens/snapshot_screen.dart';
import 'screens/profile_settings_screen.dart';
import 'widgets/custom_bottom_nav.dart';
import 'widgets/glassmorphism_widgets.dart';
import 'services/app_state.dart';
import 'services/chat_service.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
        ChangeNotifierProvider(create: (_) => ChatService()),
      ],
      child: const CareHackApp(),
    ),
  );
}

class CareHackApp extends StatefulWidget {
  const CareHackApp({Key? key}) : super(key: key);

  @override
  State<CareHackApp> createState() => _CareHackAppState();
}

class _CareHackAppState extends State<CareHackApp> {
  ThemeMode _themeMode = ThemeMode.system;
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeDashboardScreen(),
    JournalScreen(),
    MedicationTrackerScreen(),
    InsightsScreen(),
    SnapshotScreen(),
    ProfileSettingsScreen(),
  ];

  void _toggleTheme() {
    setState(() {
      switch (_themeMode) {
        case ThemeMode.light:
          _themeMode = ThemeMode.dark;
          break;
        case ThemeMode.dark:
          _themeMode = ThemeMode.system;
          break;
        case ThemeMode.system:
          _themeMode = ThemeMode.light;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CareHack Medical Diary',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      home: GradientBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: _screens[_currentIndex],
          bottomNavigationBar: CustomBottomNav(
            currentIndex: _currentIndex,
            onTap: (i) => setState(() => _currentIndex = i),
          ),
        ),
      ),
    );
  }
}

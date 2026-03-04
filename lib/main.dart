import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/alarms/alarms_screen.dart';
import 'screens/history/history_screen.dart';
import 'screens/reports/reports_screen.dart';
import 'screens/camera/camera_config_screen.dart';
import 'screens/settings/settings_screen.dart';

void main() {
  runApp(const BlackSmokeApp());
}

class BlackSmokeApp extends StatelessWidget {
  const BlackSmokeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '黑烟监控系统',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardScreen(),
        '/alarms': (context) => const AlarmsScreen(),
        '/history': (context) => const HistoryScreen(),
        '/reports': (context) => const ReportsScreen(),
        '/camera': (context) => const CameraConfigScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}

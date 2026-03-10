import 'package:flutter/material.dart';
import 'package:goldrush/core/app_theme.dart';
import 'package:goldrush/core/constants.dart';
import 'package:goldrush/core/enums.dart';
import 'package:goldrush/data/models/check_in_model.dart';
import 'package:goldrush/data/models/goal_model.dart';
import 'package:goldrush/data/models/habit_model.dart';
import 'package:goldrush/data/models/settings_model.dart';
import 'package:goldrush/presentation/providers/goal_provider.dart';
import 'package:goldrush/presentation/providers/habit_provider.dart';
import 'package:goldrush/presentation/providers/settings_provider.dart';
import 'package:goldrush/presentation/providers/stats_provider.dart';
import 'package:goldrush/presentation/screens/goal_screen.dart';
import 'package:goldrush/presentation/screens/habit_screen.dart';
import 'package:goldrush/presentation/screens/settings_screen.dart';
import 'package:goldrush/presentation/screens/stats_screen.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await Hive.initFlutter();
  
  // Register Adapters
  Hive.registerAdapter(HabitTypeAdapter());
  Hive.registerAdapter(GoalStatusAdapter());
  Hive.registerAdapter(CheckInStatusAdapter());
  Hive.registerAdapter(HabitModelAdapter());
  Hive.registerAdapter(GoalModelAdapter());
  Hive.registerAdapter(CheckInModelAdapter());
  Hive.registerAdapter(SettingsModelAdapter());
  
  // Open necessary boxes
  await Hive.openBox(AppConstants.settingsBoxName);
  await Hive.openBox<HabitModel>(AppConstants.habitBoxName);
  await Hive.openBox<GoalModel>(AppConstants.goalBoxName);
  await Hive.openBox<CheckInModel>('check_ins');

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HabitProvider()),
        ChangeNotifierProvider(create: (_) => GoalProvider()),
        ChangeNotifierProvider(create: (_) => StatsProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()..init()),
      ],
      child: const GoldrushApp(),
    ),
  );
}

class GoldrushApp extends StatelessWidget {
  const GoldrushApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settingsProvider, child) {
        return MaterialApp(
          title: AppConstants.appName,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: settingsProvider.themeMode,
          debugShowCheckedModeBanner: false,
          home: const MainNavigationScreen(),
        );
      },
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HabitScreen(),
    const GoalScreen(),
    const StatsScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.check_circle_outline),
            selectedIcon: Icon(Icons.check_circle),
            label: 'Thói quen',
          ),
          NavigationDestination(
            icon: Icon(Icons.flag_outlined),
            selectedIcon: Icon(Icons.flag),
            label: 'Mục tiêu',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Thống kê',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Cài đặt',
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:household_bin_capacity_planner/app_routes.dart';
import 'package:household_bin_capacity_planner/screens/calculator_screen.dart';
import 'package:household_bin_capacity_planner/screens/history_screen.dart';
import 'package:household_bin_capacity_planner/theme/app_theme.dart';
import 'package:household_bin_capacity_planner/screens/home_screen.dart';
import 'package:household_bin_capacity_planner/screens/result_screen.dart';
import 'package:household_bin_capacity_planner/widgets/app_navigation_shell.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Household Bin Capacity Planner',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (_) =>
            const AppNavigationShell(selectedIndex: 0, child: HomeScreen()),
        AppRoutes.calculator: (_) => const AppNavigationShell(
          selectedIndex: 1,
          child: CalculatorScreen(),
        ),
        AppRoutes.results: (_) =>
            const AppNavigationShell(selectedIndex: 2, child: ResultScreen()),
        AppRoutes.history: (_) =>
            const AppNavigationShell(selectedIndex: 3, child: HistoryScreen()),
      },
    );
  }
}

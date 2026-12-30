import 'package:material_ui/material_ui.dart';

import '../app_routes.dart';

class AppNavigationShell extends StatelessWidget {
  const AppNavigationShell({
    super.key,
    required this.selectedIndex,
    required this.child,
  });

  final int selectedIndex;
  final Widget child;

  static const _destinations = [
    (AppRoutes.home, 'Home', Icons.home_outlined, Icons.home_rounded),
    (
      AppRoutes.calculator,
      'Calculator',
      Icons.calculate_outlined,
      Icons.calculate_rounded,
    ),
    (
      AppRoutes.results,
      'Results',
      Icons.assessment_outlined,
      Icons.assessment_rounded,
    ),
    (
      AppRoutes.history,
      'History',
      Icons.history_outlined,
      Icons.history_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final title = _destinations[selectedIndex].$2;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedIndex == 0
              ? 'Household Bin Capacity Planner'
              : '$title - Household Bin Capacity Planner',
        ),
        actions: selectedIndex == 0
            ? [
                IconButton(
                  tooltip: 'About',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'A simple planner for smarter household waste-bin choices.',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.info_outline_rounded),
                ),
                const SizedBox(width: 8),
              ]
            : null,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 900) {
            return Row(
              children: [
                NavigationRail(
                  selectedIndex: selectedIndex,
                  labelType: NavigationRailLabelType.all,
                  onDestinationSelected: (index) => _navigateTo(context, index),
                  destinations: [
                    for (final destination in _destinations)
                      NavigationRailDestination(
                        icon: Icon(destination.$3),
                        selectedIcon: Icon(destination.$4),
                        label: Text(destination.$2),
                      ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: child),
              ],
            );
          }

          return Column(
            children: [
              Expanded(child: child),
              NavigationBar(
                selectedIndex: selectedIndex,
                onDestinationSelected: (index) => _navigateTo(context, index),
                destinations: [
                  for (final destination in _destinations)
                    NavigationDestination(
                      icon: Icon(destination.$3),
                      selectedIcon: Icon(destination.$4),
                      label: destination.$2,
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  void _navigateTo(BuildContext context, int index) {
    if (index == selectedIndex) {
      return;
    }

    Navigator.of(context)
        .pushNamedAndRemoveUntil(_destinations[index].$1, (_) => false);
  }
}

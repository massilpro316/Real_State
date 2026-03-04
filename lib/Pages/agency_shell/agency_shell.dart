import 'package:flutter/material.dart';
import 'package:chamsou/Agency/dashboard/views/screens/agency_dashboard_screen.dart';
import 'package:chamsou/Agency/orders/views/screens/agency_orders_screen.dart';
import 'package:chamsou/Agency/clients/views/screens/agency_users_screen.dart';
import 'package:chamsou/Features/profile/presentation/screens/my_profile_screen.dart';

class AgencyShell extends StatefulWidget {
  const AgencyShell({super.key});

  @override
  State<AgencyShell> createState() => _AgencyShellState();
}

class _AgencyShellState extends State<AgencyShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: const [
          AgencyDashboardScreen(),
          AgencyOrdersScreen(),
          AgencyUsersScreen(),
          MyProfileScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long_rounded),
            label: 'Orders',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline_rounded),
            selectedIcon: Icon(Icons.people_rounded),
            label: 'Users',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

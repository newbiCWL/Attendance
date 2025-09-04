
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // TODO: Navigate to settings screen
            },
          ),
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16.0),
        children: <Widget>[
          _buildDashboardTile(
            context,
            icon: Icons.check_circle_outline,
            title: 'Attendance',
            onTap: () => context.go('/attendance'),
          ),
          _buildDashboardTile(
            context,
            icon: Icons.calendar_view_week,
            title: 'Weekly Report',
            onTap: () => context.go('/weekly-report'),
          ),
          _buildDashboardTile(
            context,
            icon: Icons.calendar_today,
            title: 'Monthly Report',
            onTap: () => context.go('/monthly-report'),
          ),
          _buildDashboardTile(
            context,
            icon: Icons.people,
            title: 'Student Management',
            onTap: () => context.go('/student-management'),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardTile(BuildContext context, {required IconData icon, required String title, required VoidCallback onTap}) {
    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(icon, size: 50.0, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16.0),
            Text(title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}

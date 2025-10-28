import 'package:flutter/material.dart';
import 'student_list_screen.dart';
import 'mark_attendance_screen.dart';
import 'attendance_history_screen.dart';
import 'reports_screen.dart';
import 'calendar_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Attendance'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfileScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(20),
        childAspectRatio: 1.0,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        children: [
          _buildMenuCard(
            context,
            'Class List',
            Icons.school,
            Colors.blue,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const StudentListScreen()),
            ),
          ),
          _buildMenuCard(
            context,
            'Mark Attendance',
            Icons.qr_code_scanner,
            Colors.green,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const MarkAttendanceScreen()),
            ),
          ),
          _buildMenuCard(
            context,
            'Attendance History',
            Icons.history,
            Colors.orange,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const AttendanceHistoryScreen()),
            ),
          ),
          _buildMenuCard(
            context,
            'Reports',
            Icons.analytics,
            Colors.purple,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const ReportsScreen()),
            ),
          ),
          _buildMenuCard(
            context,
            'Calendar',
            Icons.calendar_today,
            Colors.red,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const CalendarScreen()),
            ),
          ),
          _buildMenuCard(
            context,
            'Settings',
            Icons.settings,
            Colors.grey,
            () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const SettingsScreen()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 32, color: color),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
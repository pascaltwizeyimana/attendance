import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';
import '../providers/attendance_provider.dart';
import 'student_list_page.dart';
import 'add_student_page.dart';
import 'mark_attendance_page.dart';
import 'attendance_report_page.dart';
import 'teacher_attendance_report_page.dart';
import 'login_page.dart';
import '../widgets/stats_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final studentProvider = Provider.of<StudentProvider>(context);
    final attendanceProvider = Provider.of<AttendanceProvider>(context);
    int totalStudents = studentProvider.students.length;
    final today = DateTime.now();
    final todayStats = attendanceProvider.getAttendanceStats(today);

    void logout() {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("CSAMZ Attendance System - Admin"),
        actions: [
          TextButton.icon(
            onPressed: logout,
            icon: const Icon(Icons.logout, color: Colors.white),
            label: const Text("Logout", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.purple.shade50,
              Colors.orange.shade50,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Header Card
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: LinearGradient(
                        colors: [Colors.purple.shade700, Colors.orange.shade600],
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.sports_basketball,
                          size: 40,
                          color: Colors.orange.shade200,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Welcome Admin",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                "Manage your basketball team attendance",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.orange.shade100,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Stats Cards
                LayoutBuilder(
                  builder: (context, constraints) {
                    return Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        StatsCard(
                          title: "Total Students",
                          value: totalStudents.toString(),
                          color: Colors.orange,
                        ),
                        StatsCard(
                          title: "Today's Present",
                          value: todayStats['present'].toString(),
                          color: Colors.green,
                        ),
                        StatsCard(
                          title: "Today's Absent",
                          value: todayStats['absent'].toString(),
                          color: Colors.red,
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 20),
                // Action Buttons
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isMobile = constraints.maxWidth < 600;
                    return Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        SizedBox(
                          width: isMobile ? double.infinity : 150,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const AddStudentPage()));
                            },
                            icon: const Icon(Icons.person_add),
                            label: const Text("Add Student"),
                          ),
                        ),
                        SizedBox(
                          width: isMobile ? double.infinity : 150,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const StudentListPage()));
                            },
                            icon: const Icon(Icons.list),
                            label: const Text("View Students"),
                          ),
                        ),
                        SizedBox(
                          width: isMobile ? double.infinity : 150,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const MarkAttendancePage()));
                            },
                            icon: const Icon(Icons.check_circle),
                            label: const Text("Mark Attendance"),
                          ),
                        ),
                        SizedBox(
                          width: isMobile ? double.infinity : 150,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const AttendanceReportPage()));
                            },
                            icon: const Icon(Icons.report),
                            label: const Text("Attendance Report"),
                          ),
                        ),
                        SizedBox(
                          width: isMobile ? double.infinity : 150,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const TeacherAttendanceReportPage()));
                            },
                            icon: const Icon(Icons.school),
                            label: const Text("Teacher Records"),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

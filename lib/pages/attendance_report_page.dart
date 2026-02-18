import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/attendance_provider.dart';
import '../providers/student_provider.dart';
import '../models/attendance.dart';

class AttendanceReportPage extends StatefulWidget {
  const AttendanceReportPage({super.key});

  @override
  State<AttendanceReportPage> createState() => _AttendanceReportPageState();
}

class _AttendanceReportPageState extends State<AttendanceReportPage> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final attendanceProvider = Provider.of<AttendanceProvider>(context);
    final studentProvider = Provider.of<StudentProvider>(context);
    final stats = attendanceProvider.getAttendanceStats(selectedDate);
    final records = attendanceProvider.getRecordsByDate(selectedDate);

    return Scaffold(
      appBar: AppBar(title: const Text("Attendance Report")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                const Text("Date: "),
                TextButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) {
                      setState(() => selectedDate = picked);
                    }
                  },
                  child: Text("${selectedDate.toLocal()}".split(' ')[0]),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("Total: ${stats['total']}"),
                Text("Present: ${stats['present']}"),
                Text("Absent: ${stats['absent']}"),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: studentProvider.students.length,
              itemBuilder: (context, index) {
                final student = studentProvider.students[index];
                final record = records.firstWhere(
                  (r) => r.studentId == student.id,
                  orElse: () => Attendance(studentId: student.id, date: selectedDate, isPresent: false),
                );
                return ListTile(
                  title: Text(student.name),
                  subtitle: Text(student.course),
                  trailing: Text(record.isPresent ? "Present" : "Absent"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
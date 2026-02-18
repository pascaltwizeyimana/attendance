import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';
import '../providers/attendance_provider.dart';
import '../models/attendance.dart';

class MarkAttendancePage extends StatefulWidget {
  const MarkAttendancePage({super.key});

  @override
  State<MarkAttendancePage> createState() => _MarkAttendancePageState();
}

class _MarkAttendancePageState extends State<MarkAttendancePage> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final studentProvider = Provider.of<StudentProvider>(context);
    final attendanceProvider = Provider.of<AttendanceProvider>(context);
    final students = studentProvider.students;
    final attendanceRecords = attendanceProvider.getRecordsByDate(selectedDate);

    return Scaffold(
      appBar: AppBar(title: const Text("Mark Attendance")),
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
          Expanded(
            child: ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                final student = students[index];
                final record = attendanceRecords.firstWhere(
                  (r) => r.studentId == student.id,
                  orElse: () => Attendance(studentId: student.id, date: selectedDate, isPresent: false),
                );
                return CheckboxListTile(
                  title: Text(student.name),
                  subtitle: Text(student.course),
                  value: record.isPresent,
                  onChanged: (value) {
                    attendanceProvider.markAttendance(student.id, selectedDate, value ?? false);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
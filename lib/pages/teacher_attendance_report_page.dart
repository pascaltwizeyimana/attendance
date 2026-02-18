import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/teacher_provider.dart';
import '../providers/attendance_provider.dart';
import '../providers/student_provider.dart';
import '../models/attendance.dart';

class TeacherAttendanceReportPage extends StatefulWidget {
  const TeacherAttendanceReportPage({super.key});

  @override
  State<TeacherAttendanceReportPage> createState() =>
      _TeacherAttendanceReportPageState();
}

class _TeacherAttendanceReportPageState
    extends State<TeacherAttendanceReportPage> {
  DateTime selectedDate = DateTime.now();
  String? selectedTeacherId;

  @override
  Widget build(BuildContext context) {
    final teacherProvider = Provider.of<TeacherProvider>(context);
    final attendanceProvider = Provider.of<AttendanceProvider>(context);
    final studentProvider = Provider.of<StudentProvider>(context);
    final teachers = teacherProvider.teachers;
    final records = attendanceProvider.getRecordsByDate(selectedDate);

    final teacherRecords = selectedTeacherId != null
        ? records.where((r) => r.teacherId == selectedTeacherId).toList()
        : records;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Teacher Attendance Records"),
        backgroundColor: Colors.purple.shade800,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Row(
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
                const SizedBox(height: 10),
                DropdownButton<String?>(
                  hint: const Text("Select Teacher"),
                  value: selectedTeacherId,
                  items: [
                    const DropdownMenuItem(
                      value: null,
                      child: Text("All Teachers"),
                    ),
                    ...teachers.map((teacher) {
                      return DropdownMenuItem(
                        value: teacher.id,
                        child: Text("${teacher.name} (${teacher.subject})"),
                      );
                    }),
                  ],
                  onChanged: (value) {
                    setState(() => selectedTeacherId = value);
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              "Total Marked: ${teacherRecords.length} / ${studentProvider.students.length}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: teacherRecords.isEmpty
                ? const Center(
                    child: Text("No attendance records for selected filters"),
                  )
                : ListView.builder(
                    itemCount: studentProvider.students.length,
                    itemBuilder: (context, index) {
                      final student = studentProvider.students[index];
                      final record = teacherRecords.firstWhere(
                        (r) => r.studentId == student.id,
                        orElse: () => Attendance(
                          studentId: student.id,
                          date: selectedDate,
                          isPresent: false,
                        ),
                      );

                      final teacher = record.teacherId != null
                          ? teacherProvider.getTeacherById(record.teacherId!)
                          : null;

                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        child: ListTile(
                          title: Text(student.name),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Course: ${student.course}"),
                              if (teacher != null)
                                Text(
                                    "Marked by: ${teacher.name} (${teacher.subject})"),
                            ],
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: record.isPresent
                                  ? Colors.green.shade200
                                  : Colors.red.shade200,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(
                              record.isPresent ? "Present" : "Absent",
                              style: TextStyle(
                                color: record.isPresent
                                    ? Colors.green.shade800
                                    : Colors.red.shade800,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

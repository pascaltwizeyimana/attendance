import 'package:flutter/material.dart';
import '../models/attendance.dart';
import 'student_provider.dart';

class AttendanceProvider extends ChangeNotifier {
  final List<Attendance> _records = [];
  StudentProvider _studentProvider;

  AttendanceProvider(this._studentProvider);

  void updateStudentProvider(StudentProvider studentProvider) {
    _studentProvider = studentProvider;
  }

  List<Attendance> get records => _records;

  void markAttendance(String studentId, DateTime date, bool present, {String? teacherId}) {
    final existing = _records.firstWhere(
        (r) => r.studentId == studentId && r.date.year == date.year && r.date.month == date.month && r.date.day == date.day,
        orElse: () => Attendance(studentId: studentId, date: date));

    existing.isPresent = present;
    existing.teacherId = teacherId;
    if (!_records.contains(existing)) _records.add(existing);

    notifyListeners();
  }

  List<Attendance> getRecordsByDate(DateTime date) {
    return _records.where((r) => r.date.year == date.year && r.date.month == date.month && r.date.day == date.day).toList();
  }

  int presentCountByDate(DateTime date) {
    return getRecordsByDate(date).where((r) => r.isPresent).length;
  }

  int absentCountByDate(DateTime date) {
    final totalStudents = _studentProvider.students.length;
    return totalStudents - presentCountByDate(date);
  }

  Map<String, dynamic> getAttendanceStats(DateTime date) {
    final present = presentCountByDate(date);
    final absent = absentCountByDate(date);
    return {
      'total': _studentProvider.students.length,
      'present': present,
      'absent': absent,
    };
  }

  List<Map<String, dynamic>> getStudentAttendanceReport(String studentId) {
    final studentRecords = _records.where((r) => r.studentId == studentId).toList();
    return studentRecords.map((r) => {
      'date': r.date,
      'isPresent': r.isPresent,
    }).toList();
  }
}

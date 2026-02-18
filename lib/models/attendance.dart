import 'package:uuid/uuid.dart';

class Attendance {
  String id;
  final String studentId;
  final DateTime date;
  bool isPresent;
  String? teacherId;

  Attendance({
    String? id,
    required this.studentId,
    required this.date,
    this.isPresent = false,
    this.teacherId,
  }) : id = id ?? const Uuid().v4();
}

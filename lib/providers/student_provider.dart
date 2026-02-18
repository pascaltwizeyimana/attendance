
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/student.dart';

class StudentProvider extends ChangeNotifier {
  final List<Student> _students = [];
  final _uuid = const Uuid();

  List<Student> get students => _students;

  void addStudent(String name, String email, String course, {String? photoPath}) {
    _students.add(Student(
        id: _uuid.v4(), name: name, email: email, course: course, photoPath: photoPath));
    notifyListeners();
  }

  void editStudent(String id, String name, String email, String course, {String? photoPath}) {
    final index = _students.indexWhere((s) => s.id == id);
    if (index != -1) {
      _students[index] = Student(
          id: id, name: name, email: email, course: course, photoPath: photoPath);
      notifyListeners();
    }
  }

  void deleteStudent(String id) {
    _students.removeWhere((s) => s.id == id);
    notifyListeners();
  }

  List<Student> searchStudent(String query) {
    return _students
        .where((s) => s.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  Student? getStudentById(String id) {
    final index = _students.indexWhere((s) => s.id == id);
    return index != -1 ? _students[index] : null;
  }

  // Add sample Lakers students for testing
  void addSampleLakersStudents() {
    final lakersStudents = [
      {'name': 'LeBron James', 'email': 'lebron.james@lakers.com', 'course': 'Forward'},
      {'name': 'Anthony Davis', 'email': 'anthony.davis@lakers.com', 'course': 'Center'},
      {'name': 'Austin Reaves', 'email': 'austin.reaves@lakers.com', 'course': 'Guard'},
      {'name': 'D\'Angelo Russell', 'email': 'dangelo.russell@lakers.com', 'course': 'Guard'},
      {'name': 'Rui Hachimura', 'email': 'rui.hachimura@lakers.com', 'course': 'Forward'},
      {'name': 'Jaxson Hayes', 'email': 'jaxson.hayes@lakers.com', 'course': 'Center'},
      {'name': 'Gabe Vincent', 'email': 'gabe.vincent@lakers.com', 'course': 'Guard'},
      {'name': 'Cam Reddish', 'email': 'cam.reddish@lakers.com', 'course': 'Forward'},
      {'name': 'Jarred Vanderbilt', 'email': 'jarred.vanderbilt@lakers.com', 'course': 'Forward'},
      {'name': 'Christian Wood', 'email': 'christian.wood@lakers.com', 'course': 'Center'},
      {'name': 'Maxwell Lewis', 'email': 'maxwell.lewis@lakers.com', 'course': 'Guard'},
      {'name': 'Dalton Knecht', 'email': 'dalton.knecht@lakers.com', 'course': 'Guard'},
    ];

    for (var student in lakersStudents) {
      addStudent(
        student['name']!,
        student['email']!,
        student['course']!,
      );
    }
  }
}

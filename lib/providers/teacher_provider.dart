import 'package:flutter/material.dart';
import '../models/teacher.dart';
import 'package:uuid/uuid.dart';

class TeacherProvider extends ChangeNotifier {
  final List<Teacher> _teachers = [];
  final uuid = const Uuid();
  Teacher? _currentTeacher;

  List<Teacher> get teachers => _teachers;
  Teacher? get currentTeacher => _currentTeacher;

  // Register a new teacher
  bool registerTeacher(String name, String email, String password, String subject) {
    // Check if email already exists
    if (_teachers.any((t) => t.email == email)) {
      return false;
    }

    _teachers.add(Teacher(
      id: uuid.v4(),
      name: name,
      email: email,
      password: password,
      subject: subject,
    ));
    notifyListeners();
    return true;
  }

  // Login teacher
  bool loginTeacher(String email, String password) {
    final teacher = _teachers.firstWhere(
      (t) => t.email == email && t.password == password,
      orElse: () => Teacher(
        id: '',
        name: '',
        email: '',
        password: '',
        subject: '',
      ),
    );

    if (teacher.id.isNotEmpty) {
      _currentTeacher = teacher;
      notifyListeners();
      return true;
    }
    return false;
  }

  // Logout teacher
  void logoutTeacher() {
    _currentTeacher = null;
    notifyListeners();
  }

  // Get teacher by ID
  Teacher? getTeacherById(String id) {
    try {
      return _teachers.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }

  // Update teacher
  void updateTeacher(String id, String name, String email, String subject) {
    final index = _teachers.indexWhere((t) => t.id == id);
    if (index != -1) {
      _teachers[index].name = name;
      _teachers[index].email = email;
      _teachers[index].subject = subject;
      notifyListeners();
    }
  }

  // Delete teacher
  void deleteTeacher(String id) {
    _teachers.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}

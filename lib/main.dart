import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/student_provider.dart';
import 'providers/attendance_provider.dart';
import 'providers/teacher_provider.dart';
import 'pages/login_page.dart';
import 'theme/basketball_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => StudentProvider()),
        ChangeNotifierProvider(create: (_) => TeacherProvider()),
        ChangeNotifierProxyProvider<StudentProvider, AttendanceProvider>(
          create: (context) => AttendanceProvider(context.read<StudentProvider>()),
          update: (context, studentProvider, attendanceProvider) => attendanceProvider!..updateStudentProvider(studentProvider),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "CSAMZ Attendance",
        theme: BasketballTheme.lightTheme,
        home: const LoginPage(),
      ),
    );
  }
}

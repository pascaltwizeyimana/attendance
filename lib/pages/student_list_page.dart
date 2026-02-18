import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';

class StudentListPage extends StatefulWidget {
  const StudentListPage({super.key});

  @override
  State<StudentListPage> createState() => _StudentListPageState();
}

class _StudentListPageState extends State<StudentListPage> {
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StudentProvider>(context);
    final students = searchQuery.isEmpty
        ? provider.students
        : provider.searchStudent(searchQuery);

    return Scaffold(
      appBar: AppBar(title: const Text("Students")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search student...",
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: DataTable(
                columns: const [
                  DataColumn(label: Text("Name")),
                  DataColumn(label: Text("Email")),
                  DataColumn(label: Text("Course")),
                  DataColumn(label: Text("Actions")),
                ],
                rows: students
                    .map(
                      (student) => DataRow(cells: [
                        DataCell(Text(student.name)),
                        DataCell(Text(student.email)),
                        DataCell(Text(student.course)),
                        DataCell(Row(
                          children: [
                            IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () {
                                  provider.deleteStudent(student.id);
                                }),
                          ],
                        )),
                      ]),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

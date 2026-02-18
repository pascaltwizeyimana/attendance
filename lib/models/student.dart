class Student {
  String id;
  String name;
  String email;
  String course;
  String? photoPath;

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.course,
    this.photoPath,
  });
}

class Teacher {
  String id;
  String name;
  String email;
  String password;
  String subject;
  bool isActive;

  Teacher({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.subject,
    this.isActive = true,
  });
}

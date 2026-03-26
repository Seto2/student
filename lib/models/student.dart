class Student {
  const Student({
    required this.id,
    required this.name,
    required this.phone,
    required this.registrationNumber,
    required this.courseName,
    required this.avatarLabel,
  });

  final String id;
  final String name;
  final String phone;
  final String registrationNumber;
  final String courseName;
  final String avatarLabel;

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      registrationNumber: json['registrationNumber'] as String,
      courseName: json['courseName'] as String,
      avatarLabel: json['avatarLabel'] as String,
    );
  }
}

class Student {
  final String id;
  final String name;
  final String email;
  final String rollNumber;
  final String classId;

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.rollNumber,
    required this.classId,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'rollNumber': rollNumber,
      'classId': classId,
    };
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      rollNumber: json['rollNumber'],
      classId: json['classId'],
    );
  }
}
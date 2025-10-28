class Class {
  final String id;
  final String name;
  final String subject;
  final String teacherId;
  final String schedule;
  final int studentCount;

  Class({
    required this.id,
    required this.name,
    required this.subject,
    required this.teacherId,
    required this.schedule,
    this.studentCount = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'subject': subject,
      'teacherId': teacherId,
      'schedule': schedule,
      'studentCount': studentCount,
    };
  }

  factory Class.fromJson(Map<String, dynamic> json) {
    return Class(
      id: json['id'],
      name: json['name'],
      subject: json['subject'],
      teacherId: json['teacherId'],
      schedule: json['schedule'],
      studentCount: json['studentCount'] ?? 0,
    );
  }
}
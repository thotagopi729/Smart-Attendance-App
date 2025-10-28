class Attendance {
  final String id;
  final String studentId;
  final String classId;
  final DateTime date;
  final String status; // 'present', 'absent', 'late'
  final String scannedAt;

  Attendance({
    required this.id,
    required this.studentId,
    required this.classId,
    required this.date,
    required this.status,
    required this.scannedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'studentId': studentId,
      'classId': classId,
      'date': date.toIso8601String(),
      'status': status,
      'scannedAt': scannedAt,
    };
  }

  factory Attendance.fromJson(Map<String, dynamic> json) {
    return Attendance(
      id: json['id'],
      studentId: json['studentId'],
      classId: json['classId'],
      date: DateTime.parse(json['date']),
      status: json['status'],
      scannedAt: json['scannedAt'],
    );
  }
}
enum AttendanceStatus { present, absent, late }

extension AttendanceStatusX on AttendanceStatus {
  String get label {
    switch (this) {
      case AttendanceStatus.present:
        return 'Ирсэн';
      case AttendanceStatus.absent:
        return 'Тасалсан';
      case AttendanceStatus.late:
        return 'Хоцорсон';
    }
  }

  static AttendanceStatus fromValue(String value) {
    switch (value) {
      case 'absent':
        return AttendanceStatus.absent;
      case 'late':
        return AttendanceStatus.late;
      default:
        return AttendanceStatus.present;
    }
  }
}

class AttendanceRecord {
  const AttendanceRecord({
    required this.date,
    required this.lessonType,
    required this.teacher,
    required this.status,
  });

  final String date;
  final String lessonType;
  final String teacher;
  final AttendanceStatus status;

  factory AttendanceRecord.fromJson(Map<String, dynamic> json) {
    return AttendanceRecord(
      date: json['date'] as String,
      lessonType: json['lessonType'] as String,
      teacher: json['teacher'] as String,
      status: AttendanceStatusX.fromValue(json['status'] as String),
    );
  }
}

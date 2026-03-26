enum ScheduleStatus { upcoming, completed, cancelled }

extension ScheduleStatusX on ScheduleStatus {
  String get label {
    switch (this) {
      case ScheduleStatus.upcoming:
        return 'Төлөвлөгдсөн';
      case ScheduleStatus.completed:
        return 'Хийгдсэн';
      case ScheduleStatus.cancelled:
        return 'Цуцлагдсан';
    }
  }

  static ScheduleStatus fromValue(String value) {
    switch (value) {
      case 'completed':
        return ScheduleStatus.completed;
      case 'cancelled':
        return ScheduleStatus.cancelled;
      default:
        return ScheduleStatus.upcoming;
    }
  }
}

class ScheduleItem {
  const ScheduleItem({
    required this.date,
    required this.time,
    required this.teacher,
    required this.vehicle,
    required this.location,
    required this.status,
  });

  final String date;
  final String time;
  final String teacher;
  final String vehicle;
  final String location;
  final ScheduleStatus status;

  factory ScheduleItem.fromJson(Map<String, dynamic> json) {
    return ScheduleItem(
      date: json['date'] as String,
      time: json['time'] as String,
      teacher: json['teacher'] as String,
      vehicle: json['vehicle'] as String,
      location: json['location'] as String,
      status: ScheduleStatusX.fromValue(json['status'] as String),
    );
  }
}

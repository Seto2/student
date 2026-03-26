enum NotificationType { reminder, theory, attendance, exam }

extension NotificationTypeX on NotificationType {
  static NotificationType fromValue(String value) {
    switch (value) {
      case 'theory':
        return NotificationType.theory;
      case 'attendance':
        return NotificationType.attendance;
      case 'exam':
        return NotificationType.exam;
      default:
        return NotificationType.reminder;
    }
  }
}

class NotificationItem {
  const NotificationItem({
    required this.title,
    required this.message,
    required this.date,
    required this.type,
  });

  final String title;
  final String message;
  final String date;
  final NotificationType type;

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      title: json['title'] as String,
      message: json['message'] as String,
      date: json['date'] as String,
      type: NotificationTypeX.fromValue(json['type'] as String),
    );
  }
}

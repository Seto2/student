enum LessonStatus { notStarted, inProgress, completed }

extension LessonStatusX on LessonStatus {
  String get label {
    switch (this) {
      case LessonStatus.notStarted:
        return 'Эхлээгүй';
      case LessonStatus.inProgress:
        return 'Үзэж байна';
      case LessonStatus.completed:
        return 'Дууссан';
    }
  }

  static LessonStatus fromValue(String value) {
    switch (value) {
      case 'inProgress':
        return LessonStatus.inProgress;
      case 'completed':
        return LessonStatus.completed;
      default:
        return LessonStatus.notStarted;
    }
  }
}

class Lesson {
  const Lesson({
    required this.id,
    required this.title,
    required this.category,
    required this.durationMinutes,
    required this.status,
    required this.description,
    required this.keyTopics,
    required this.notes,
  });

  final String id;
  final String title;
  final String category;
  final int durationMinutes;
  final LessonStatus status;
  final String description;
  final List<String> keyTopics;
  final String notes;

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      durationMinutes: json['durationMinutes'] as int,
      status: LessonStatusX.fromValue(json['status'] as String),
      description: json['description'] as String,
      keyTopics: List<String>.from(json['keyTopics'] as List<dynamic>),
      notes: json['notes'] as String,
    );
  }
}

class Course {
  const Course({
    required this.name,
    required this.packageType,
    required this.instructorName,
    required this.startDate,
    required this.endDate,
    required this.totalLessonCount,
    required this.status,
    required this.paymentSummary,
  });

  final String name;
  final String packageType;
  final String instructorName;
  final String startDate;
  final String endDate;
  final int totalLessonCount;
  final String status;
  final String paymentSummary;

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      name: json['name'] as String,
      packageType: json['packageType'] as String,
      instructorName: json['instructorName'] as String,
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      totalLessonCount: json['totalLessonCount'] as int,
      status: json['status'] as String,
      paymentSummary: json['paymentSummary'] as String,
    );
  }
}

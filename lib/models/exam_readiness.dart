class ExamReadiness {
  const ExamReadiness({
    required this.overallStatus,
    required this.theoryReadiness,
    required this.practicalReadiness,
    required this.teacherRecommendation,
    required this.weakAreas,
    required this.nextSteps,
  });

  final String overallStatus;
  final int theoryReadiness;
  final int practicalReadiness;
  final String teacherRecommendation;
  final List<String> weakAreas;
  final List<String> nextSteps;

  factory ExamReadiness.fromJson(Map<String, dynamic> json) {
    return ExamReadiness(
      overallStatus: json['overallStatus'] as String,
      theoryReadiness: json['theoryReadiness'] as int,
      practicalReadiness: json['practicalReadiness'] as int,
      teacherRecommendation: json['teacherRecommendation'] as String,
      weakAreas: List<String>.from(json['weakAreas'] as List<dynamic>),
      nextSteps: List<String>.from(json['nextSteps'] as List<dynamic>),
    );
  }
}

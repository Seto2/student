class SkillProgress {
  const SkillProgress({
    required this.title,
    required this.progress,
  });

  final String title;
  final double progress;

  factory SkillProgress.fromJson(Map<String, dynamic> json) {
    return SkillProgress(
      title: json['title'] as String,
      progress: (json['progress'] as num).toDouble(),
    );
  }
}

class PracticeProgress {
  const PracticeProgress({
    required this.completedHours,
    required this.totalHours,
    required this.theoryCompletion,
    required this.attendanceRate,
    required this.skills,
    required this.teacherNotes,
  });

  final int completedHours;
  final int totalHours;
  final int theoryCompletion;
  final int attendanceRate;
  final List<SkillProgress> skills;
  final String teacherNotes;

  factory PracticeProgress.fromJson(Map<String, dynamic> json) {
    return PracticeProgress(
      completedHours: json['completedHours'] as int,
      totalHours: json['totalHours'] as int,
      theoryCompletion: json['theoryCompletion'] as int,
      attendanceRate: json['attendanceRate'] as int,
      skills: (json['skills'] as List<dynamic>)
          .map((item) => SkillProgress.fromJson(item as Map<String, dynamic>))
          .toList(),
      teacherNotes: json['teacherNotes'] as String,
    );
  }
}

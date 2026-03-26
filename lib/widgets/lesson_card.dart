import 'package:driving_school_student_demo/core/constants/app_colors.dart';
import 'package:driving_school_student_demo/models/lesson.dart';
import 'package:driving_school_student_demo/widgets/app_card.dart';
import 'package:driving_school_student_demo/widgets/primary_button.dart';
import 'package:driving_school_student_demo/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class LessonCard extends StatelessWidget {
  const LessonCard({
    super.key,
    required this.lesson,
    required this.onTap,
  });

  final Lesson lesson;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(lesson.title, style: Theme.of(context).textTheme.titleMedium),
              ),
              StatusBadge(
                label: lesson.status.label,
                backgroundColor: _statusColor(lesson.status),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text('${lesson.category} • ${lesson.durationMinutes} мин'),
          const SizedBox(height: 10),
          Text(lesson.description),
          const SizedBox(height: 16),
          PrimaryButton(
            label: lesson.status == LessonStatus.completed
                ? 'Дахин үзэх'
                : lesson.status == LessonStatus.inProgress
                    ? 'Үргэлжлүүлэх'
                    : 'Эхлүүлэх',
            onPressed: onTap,
          ),
        ],
      ),
    );
  }

  Color _statusColor(LessonStatus status) {
    switch (status) {
      case LessonStatus.completed:
        return AppColors.success;
      case LessonStatus.inProgress:
        return AppColors.info;
      case LessonStatus.notStarted:
        return AppColors.warning;
    }
  }
}

import 'package:driving_school_student_demo/core/constants/app_colors.dart';
import 'package:driving_school_student_demo/data/mock/mock_data.dart';
import 'package:driving_school_student_demo/models/attendance_record.dart';
import 'package:driving_school_student_demo/widgets/app_card.dart';
import 'package:driving_school_student_demo/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final records = MockData.attendance;
    final presentCount =
        records.where((item) => item.status == AttendanceStatus.present).length;
    final absentCount =
        records.where((item) => item.status == AttendanceStatus.absent).length;
    final lateCount = records.where((item) => item.status == AttendanceStatus.late).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Ирц')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(child: _SummaryCard(title: 'Ирсэн', value: '$presentCount', color: AppColors.success)),
              const SizedBox(width: 12),
              Expanded(child: _SummaryCard(title: 'Тасалсан', value: '$absentCount', color: AppColors.danger)),
              const SizedBox(width: 12),
              Expanded(child: _SummaryCard(title: 'Хоцорсон', value: '$lateCount', color: AppColors.warning)),
            ],
          ),
          const SizedBox(height: 18),
          ...records.map(
            (record) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: AppCard(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(record.date, style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 8),
                          Text('${record.lessonType} • ${record.teacher}'),
                        ],
                      ),
                    ),
                    StatusBadge(
                      label: record.status.label,
                      backgroundColor: _badgeColor(record.status),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _badgeColor(AttendanceStatus status) {
    switch (status) {
      case AttendanceStatus.present:
        return AppColors.success;
      case AttendanceStatus.absent:
        return AppColors.danger;
      case AttendanceStatus.late:
        return AppColors.warning;
    }
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.title,
    required this.value,
    required this.color,
  });

  final String title;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: color.withValues(alpha: 0.12),
            child: Icon(Icons.circle, size: 10, color: color),
          ),
          const SizedBox(height: 12),
          Text(value, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text(title),
        ],
      ),
    );
  }
}

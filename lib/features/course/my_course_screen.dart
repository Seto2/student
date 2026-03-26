import 'package:driving_school_student_demo/data/mock/mock_data.dart';
import 'package:driving_school_student_demo/widgets/app_card.dart';
import 'package:driving_school_student_demo/widgets/section_header.dart';
import 'package:driving_school_student_demo/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class MyCourseScreen extends StatelessWidget {
  const MyCourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final course = MockData.course;

    return Scaffold(
      appBar: AppBar(title: const Text('Миний сургалт')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'Сургалтын мэдээлэл'),
                const SizedBox(height: 12),
                const StatusBadge(label: '80% төлөгдсөн', backgroundColor: Color(0xFF233973)),
                const SizedBox(height: 18),
                _InfoRow(label: 'Курсын нэр', value: course.name),
                _InfoRow(label: 'Багц', value: course.packageType),
                _InfoRow(label: 'Инструктор', value: course.instructorName),
                _InfoRow(label: 'Эхлэх огноо', value: course.startDate),
                _InfoRow(label: 'Дуусах огноо', value: course.endDate),
                _InfoRow(label: 'Нийт хичээл', value: '${course.totalLessonCount}'),
                _InfoRow(label: 'Төлөв', value: course.status, isLast: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.isLast = false,
  });

  final String label;
  final String value;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: isLast ? null : const Border(bottom: BorderSide(color: Color(0xFFE6EAF2))),
      ),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

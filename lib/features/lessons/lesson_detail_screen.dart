import 'package:driving_school_student_demo/core/constants/app_colors.dart';
import 'package:driving_school_student_demo/models/lesson.dart';
import 'package:driving_school_student_demo/widgets/app_card.dart';
import 'package:driving_school_student_demo/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class LessonDetailScreen extends StatelessWidget {
  const LessonDetailScreen({
    super.key,
    required this.lesson,
  });

  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(lesson.title)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                colors: [Color(0xFFEAF0FF), Color(0xFFDCE7FA)],
              ),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.play_circle_fill_rounded, size: 68, color: AppColors.primary),
                SizedBox(height: 12),
                Text(
                  'Видео хичээлийн хэсэг',
                  style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Хичээлийн тайлбар', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                Text(lesson.description, style: Theme.of(context).textTheme.bodyLarge),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Гол сэдвүүд', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                ...lesson.keyTopics.map(
                  (topic) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle_outline_rounded, color: AppColors.success),
                        const SizedBox(width: 10),
                        Expanded(child: Text(topic)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Хавсаргасан тэмдэглэл', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                Text(lesson.notes),
              ],
            ),
          ),
          const SizedBox(height: 20),
          PrimaryButton(
            label: 'Дууссан гэж тэмдэглэх',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Demo горим: хичээл дууссан гэж тэмдэглэгдлээ.')),
            ),
          ),
        ],
      ),
    );
  }
}

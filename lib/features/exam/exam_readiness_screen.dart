import 'package:driving_school_student_demo/core/constants/app_colors.dart';
import 'package:driving_school_student_demo/data/mock/mock_data.dart';
import 'package:driving_school_student_demo/widgets/app_card.dart';
import 'package:driving_school_student_demo/widgets/primary_button.dart';
import 'package:driving_school_student_demo/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class ExamReadinessScreen extends StatelessWidget {
  const ExamReadinessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final exam = MockData.examReadiness;

    return Scaffold(
      appBar: AppBar(title: const Text('Шалгалтын бэлэн байдал')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StatusBadge(label: exam.overallStatus, backgroundColor: AppColors.warning),
                const SizedBox(height: 14),
                Text('Ерөнхий үнэлгээ', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 10),
                Text(exam.teacherRecommendation),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _ReadinessCard(
                  title: 'Онолын бэлтгэл',
                  percent: exam.theoryReadiness,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ReadinessCard(
                  title: 'Практик бэлтгэл',
                  percent: exam.practicalReadiness,
                  color: AppColors.info,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Багшийн зөвлөмж', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                Text(exam.teacherRecommendation),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Сул талууд', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                ...exam.weakAreas.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        const Icon(Icons.warning_amber_rounded, color: AppColors.warning),
                        const SizedBox(width: 10),
                        Expanded(child: Text(item)),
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
                Text('Дараагийн алхам', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                ...exam.nextSteps.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle_outline_rounded, color: AppColors.success),
                        const SizedBox(width: 10),
                        Expanded(child: Text(item)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          PrimaryButton(
            label: 'Mock шалгалт эхлүүлэх',
            icon: Icons.play_arrow_rounded,
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Demo горим: mock шалгалтын хэсэг дараа холбоно.')),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadinessCard extends StatelessWidget {
  const _ReadinessCard({
    required this.title,
    required this.percent,
    required this.color,
  });

  final String title;
  final int percent;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Text('$percent%', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: percent / 100,
            minHeight: 8,
            borderRadius: BorderRadius.circular(99),
            color: color,
            backgroundColor: AppColors.border,
          ),
        ],
      ),
    );
  }
}

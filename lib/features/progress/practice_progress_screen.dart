import 'package:driving_school_student_demo/core/constants/app_colors.dart';
import 'package:driving_school_student_demo/data/mock/mock_data.dart';
import 'package:driving_school_student_demo/widgets/app_card.dart';
import 'package:flutter/material.dart';

class PracticeProgressScreen extends StatelessWidget {
  const PracticeProgressScreen({
    super.key,
    this.embedded = false,
  });

  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final progress = MockData.progress;
    final double ratio = progress.completedHours / progress.totalHours;

    final Widget content = ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
      children: [
        if (embedded) ...[
          Text('Практикийн явц', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 6),
          Text(
            'Цаг, ур чадвар, багшийн тэмдэглэлийг нэг дороос харна.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 18),
        ],
        AppCard(
          child: Column(
            children: [
              SizedBox(
                height: 180,
                width: 180,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: ratio,
                      strokeWidth: 14,
                      backgroundColor: AppColors.border,
                      color: AppColors.primary,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${progress.completedHours}/${progress.totalHours}',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 6),
                        const Text('Практик цаг'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(child: _StatCard(title: 'Дууссан', value: '${progress.completedHours} цаг')),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      title: 'Үлдсэн',
                      value: '${progress.totalHours - progress.completedHours} цаг',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Ур чадварын шалгах хуудас', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              ...progress.skills.map(
                (skill) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(skill.title)),
                          Text('${(skill.progress * 100).round()}%'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: skill.progress,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(99),
                        backgroundColor: AppColors.border,
                        color: AppColors.info,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Багшийн тэмдэглэл', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              Text(progress.teacherNotes),
            ],
          ),
        ),
      ],
    );

    if (embedded) {
      return SafeArea(child: content);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Практикийн явц')),
      body: content,
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FD),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

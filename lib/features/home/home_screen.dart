import 'package:driving_school_student_demo/core/constants/app_colors.dart';
import 'package:driving_school_student_demo/data/mock/mock_data.dart';
import 'package:driving_school_student_demo/routes/app_routes.dart';
import 'package:driving_school_student_demo/widgets/app_card.dart';
import 'package:driving_school_student_demo/widgets/progress_card.dart';
import 'package:driving_school_student_demo/widgets/quick_action_tile.dart';
import 'package:driving_school_student_demo/widgets/schedule_card.dart';
import 'package:driving_school_student_demo/widgets/section_header.dart';
import 'package:driving_school_student_demo/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onTabSelected,
  });

  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final student = MockData.student;
    final course = MockData.course;
    final progress = MockData.progress;
    final upcomingSchedule = MockData.schedules.first;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                gradient: const LinearGradient(
                  colors: [AppColors.primary, Color(0xFF3A548F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.white.withValues(alpha: 0.16),
                        child: Text(
                          student.avatarLabel,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => Navigator.pushNamed(context, AppRoutePaths.notifications),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: 0.12),
                        ),
                        icon: const Icon(Icons.notifications_none_rounded, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const Text('Сайн байна уу,', style: TextStyle(color: Colors.white70, fontSize: 15)),
                  const SizedBox(height: 4),
                  Text(
                    student.name,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontSize: 26,
                        ),
                  ),
                  const SizedBox(height: 18),
                  AppCard(
                    backgroundColor: Colors.white.withValues(alpha: 0.12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Идэвхтэй сургалт', style: TextStyle(color: Colors.white70)),
                        const SizedBox(height: 6),
                        Text(
                          course.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const StatusBadge(
                              label: 'Явагдаж байна',
                              backgroundColor: Color(0xFF1F9D6A),
                            ),
                            const SizedBox(width: 10),
                            Text(course.packageType, style: const TextStyle(color: Colors.white70)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SectionHeader(
              title: 'Дараагийн жолоодлого',
              actionLabel: 'Бүгд',
              onTap: () => onTabSelected(2),
            ),
            const SizedBox(height: 12),
            ScheduleCard(item: upcomingSchedule),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Явцын товч мэдээлэл'),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 0.95,
              children: [
                ProgressCard(
                  title: 'Онолын ахиц',
                  value: '${progress.theoryCompletion}%',
                  subtitle: 'Хичээлээ тогтмол үргэлжлүүлээрэй',
                  progress: progress.theoryCompletion / 100,
                  icon: Icons.menu_book_rounded,
                ),
                ProgressCard(
                  title: 'Практик цаг',
                  value: '${progress.completedHours}/${progress.totalHours} цаг',
                  subtitle: 'Үлдсэн ${progress.totalHours - progress.completedHours} цаг',
                  progress: progress.completedHours / progress.totalHours,
                  icon: Icons.route_rounded,
                  color: AppColors.info,
                ),
                ProgressCard(
                  title: 'Ирцийн үзүүлэлт',
                  value: '${progress.attendanceRate}%',
                  subtitle: 'Шалгалтад ороход чухал нөлөөтэй',
                  progress: progress.attendanceRate / 100,
                  icon: Icons.fact_check_rounded,
                  color: AppColors.success,
                ),
                ProgressCard(
                  title: 'Шалгалтын төлөв',
                  value: MockData.examReadiness.overallStatus,
                  subtitle:
                      'Онол ${MockData.examReadiness.theoryReadiness}%, практик ${MockData.examReadiness.practicalReadiness}%',
                  progress: (MockData.examReadiness.theoryReadiness + MockData.examReadiness.practicalReadiness) / 200,
                  icon: Icons.verified_user_rounded,
                  color: AppColors.warning,
                ),
              ],
            ),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Түргэн үйлдэл'),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 0.95,
              children: [
                QuickActionTile(title: 'Миний хичээл', icon: Icons.menu_book_outlined, onTap: () => onTabSelected(1)),
                QuickActionTile(title: 'Хуваарь', icon: Icons.calendar_month_outlined, onTap: () => onTabSelected(2)),
                QuickActionTile(title: 'Явц', icon: Icons.insights_outlined, onTap: () => onTabSelected(3)),
                QuickActionTile(
                  title: 'Ирц',
                  icon: Icons.fact_check_outlined,
                  onTap: () => Navigator.pushNamed(context, AppRoutePaths.attendance),
                ),
                QuickActionTile(
                  title: 'Мэдэгдэл',
                  icon: Icons.notifications_none_rounded,
                  onTap: () => Navigator.pushNamed(context, AppRoutePaths.notifications),
                ),
                QuickActionTile(title: 'Профайл', icon: Icons.person_outline_rounded, onTap: () => onTabSelected(4)),
              ],
            ),
            const SizedBox(height: 24),
            AppCard(
              onTap: () => Navigator.pushNamed(context, AppRoutePaths.exam),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: AppColors.warning.withValues(alpha: 0.12),
                    child: const Icon(Icons.school_outlined, color: AppColors.warning),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Шалгалтын бэлэн байдал', style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 6),
                        Text(MockData.examReadiness.teacherRecommendation),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
            const SizedBox(height: 16),
            AppCard(
              onTap: () => Navigator.pushNamed(context, AppRoutePaths.course),
              child: Row(
                children: [
                  const Icon(Icons.badge_outlined, color: AppColors.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Сургалтын багц, багш, төлбөрийн төлөвийг харах',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

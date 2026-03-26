import 'package:driving_school_student_demo/core/constants/app_colors.dart';
import 'package:driving_school_student_demo/data/mock/mock_data.dart';
import 'package:driving_school_student_demo/routes/app_routes.dart';
import 'package:driving_school_student_demo/widgets/app_card.dart';
import 'package:driving_school_student_demo/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    this.embedded = false,
  });

  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final student = MockData.student;

    final Widget content = ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
      children: [
        if (embedded) ...[
          Text('Профайл', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 6),
          Text(
            'Сурагчийн мэдээлэл болон апп-ийн тохиргоогоо харна уу.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 18),
        ],
        AppCard(
          child: Column(
            children: [
              CircleAvatar(
                radius: 38,
                backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                child: Text(
                  student.avatarLabel,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                    fontSize: 22,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(student.name, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(student.phone),
              const SizedBox(height: 4),
              Text('Регистр: ${student.registrationNumber}'),
              const SizedBox(height: 4),
              Text('Курс: ${student.courseName}', textAlign: TextAlign.center),
            ],
          ),
        ),
        const SizedBox(height: 16),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _ProfileTile(
                icon: Icons.settings_outlined,
                title: 'Тохиргоо',
                onTap: () => Navigator.pushNamed(context, AppRoutePaths.settings),
              ),
              const Divider(height: 1),
              _ProfileTile(
                icon: Icons.help_outline_rounded,
                title: 'Тусламж',
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Demo горим: тусламжийн хэсэг дараа холбоно.')),
                ),
              ),
              const Divider(height: 1),
              _ProfileTile(
                icon: Icons.info_outline_rounded,
                title: 'Апп-ийн тухай',
                onTap: () {
                  showAboutDialog(
                    context: context,
                    applicationName: 'Жолооны сургалт',
                    applicationVersion: '1.0.0',
                    children: const [
                      Text('Driving school student mobile UI demo.'),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        PrimaryButton(
          label: 'Гарах',
          isSecondary: true,
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutePaths.login,
            (route) => false,
          ),
        ),
      ],
    );

    if (embedded) {
      return SafeArea(child: content);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Профайл')),
      body: content,
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }
}

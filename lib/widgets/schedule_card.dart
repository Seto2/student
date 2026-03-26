import 'package:driving_school_student_demo/core/constants/app_colors.dart';
import 'package:driving_school_student_demo/models/schedule_item.dart';
import 'package:driving_school_student_demo/widgets/app_card.dart';
import 'package:driving_school_student_demo/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class ScheduleCard extends StatelessWidget {
  const ScheduleCard({
    super.key,
    required this.item,
  });

  final ScheduleItem item;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${item.date} • ${item.time}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              StatusBadge(
                label: item.status.label,
                backgroundColor: _statusColor(item.status),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _DetailRow(icon: Icons.person_outline, text: 'Багш: ${item.teacher}'),
          _DetailRow(icon: Icons.directions_car_outlined, text: 'Машин: ${item.vehicle}'),
          _DetailRow(icon: Icons.place_outlined, text: 'Байршил: ${item.location}'),
        ],
      ),
    );
  }

  Color _statusColor(ScheduleStatus status) {
    switch (status) {
      case ScheduleStatus.completed:
        return AppColors.success;
      case ScheduleStatus.cancelled:
        return AppColors.danger;
      case ScheduleStatus.upcoming:
        return AppColors.primary;
    }
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.textSecondary),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

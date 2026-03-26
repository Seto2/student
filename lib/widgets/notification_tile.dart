import 'package:driving_school_student_demo/core/constants/app_colors.dart';
import 'package:driving_school_student_demo/models/notification_item.dart';
import 'package:flutter/material.dart';

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.item,
  });

  final NotificationItem item;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      leading: CircleAvatar(
        radius: 22,
        backgroundColor: _color.withValues(alpha: 0.12),
        child: Icon(_icon, color: _color),
      ),
      title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Text(item.message),
      ),
      trailing: Text(
        item.date,
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  IconData get _icon {
    switch (item.type) {
      case NotificationType.theory:
        return Icons.menu_book_outlined;
      case NotificationType.attendance:
        return Icons.fact_check_outlined;
      case NotificationType.exam:
        return Icons.verified_outlined;
      case NotificationType.reminder:
        return Icons.notifications_active_outlined;
    }
  }

  Color get _color {
    switch (item.type) {
      case NotificationType.theory:
        return AppColors.primary;
      case NotificationType.attendance:
        return AppColors.success;
      case NotificationType.exam:
        return AppColors.warning;
      case NotificationType.reminder:
        return AppColors.info;
    }
  }
}

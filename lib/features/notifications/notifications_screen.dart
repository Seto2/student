import 'package:driving_school_student_demo/data/mock/mock_data.dart';
import 'package:driving_school_student_demo/widgets/app_card.dart';
import 'package:driving_school_student_demo/widgets/notification_tile.dart';
import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Мэдэгдэл')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: MockData.notifications.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = MockData.notifications[index];
          return AppCard(child: NotificationTile(item: item));
        },
      ),
    );
  }
}

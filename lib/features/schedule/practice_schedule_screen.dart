import 'package:driving_school_student_demo/data/mock/mock_data.dart';
import 'package:driving_school_student_demo/models/schedule_item.dart';
import 'package:driving_school_student_demo/widgets/empty_state_widget.dart';
import 'package:driving_school_student_demo/widgets/schedule_card.dart';
import 'package:flutter/material.dart';

class PracticeScheduleScreen extends StatefulWidget {
  const PracticeScheduleScreen({
    super.key,
    this.embedded = false,
  });

  final bool embedded;

  @override
  State<PracticeScheduleScreen> createState() => _PracticeScheduleScreenState();
}

class _PracticeScheduleScreenState extends State<PracticeScheduleScreen> {
  ScheduleStatus _selectedStatus = ScheduleStatus.upcoming;

  @override
  Widget build(BuildContext context) {
    final List<ScheduleItem> items = MockData.schedules
        .where((schedule) => schedule.status == _selectedStatus)
        .toList();

    final Widget content = ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
      children: [
        if (widget.embedded) ...[
          Text('Жолоодлогын хуваарь', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 6),
          Text(
            'Удахгүй болох болон хийгдсэн гараануудаа хянаарай.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 18),
        ],
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFE6EAF2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Сешний төлөв', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 14),
              SegmentedButton<ScheduleStatus>(
                segments: const [
                  ButtonSegment(value: ScheduleStatus.upcoming, label: Text('Удахгүй')),
                  ButtonSegment(value: ScheduleStatus.completed, label: Text('Дууссан')),
                  ButtonSegment(value: ScheduleStatus.cancelled, label: Text('Цуцлагдсан')),
                ],
                selected: {_selectedStatus},
                onSelectionChanged: (selection) {
                  setState(() => _selectedStatus = selection.first);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        if (items.isEmpty)
          const EmptyStateWidget(
            title: 'Хуваарь алга',
            message: 'Сонгосон төлөвт тохирох жолоодлогын хуваарь одоогоор алга байна.',
            icon: Icons.calendar_month_outlined,
          )
        else
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: ScheduleCard(item: item),
            ),
          ),
      ],
    );

    if (widget.embedded) {
      return SafeArea(child: content);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Жолоодлогын хуваарь')),
      body: content,
    );
  }
}

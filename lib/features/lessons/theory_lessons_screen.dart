import 'package:driving_school_student_demo/data/mock/mock_data.dart';
import 'package:driving_school_student_demo/models/lesson.dart';
import 'package:driving_school_student_demo/routes/app_routes.dart';
import 'package:driving_school_student_demo/widgets/lesson_card.dart';
import 'package:driving_school_student_demo/widgets/section_header.dart';
import 'package:flutter/material.dart';

class TheoryLessonsScreen extends StatefulWidget {
  const TheoryLessonsScreen({
    super.key,
    this.embedded = false,
  });

  final bool embedded;

  @override
  State<TheoryLessonsScreen> createState() => _TheoryLessonsScreenState();
}

class _TheoryLessonsScreenState extends State<TheoryLessonsScreen> {
  String _selectedCategory = 'Бүгд';
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final List<String> categories = [
      'Бүгд',
      ...MockData.lessons.map((lesson) => lesson.category).toSet(),
    ];

    final List<Lesson> filteredLessons = MockData.lessons.where((lesson) {
      final bool matchesCategory =
          _selectedCategory == 'Бүгд' || lesson.category == _selectedCategory;
      final bool matchesQuery = lesson.title.toLowerCase().contains(_query.toLowerCase());
      return matchesCategory && matchesQuery;
    }).toList();

    final Widget content = ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
      children: [
        if (widget.embedded) ...[
          Text('Онолын хичээл', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 6),
          Text(
            'Хичээлүүдээ ангиллаар нь шүүж, үргэлжлүүлэн үзээрэй.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 18),
        ],
        const SectionHeader(title: 'Хичээл хайх'),
        const SizedBox(height: 12),
        TextField(
          decoration: const InputDecoration(
            hintText: 'Хичээлийн нэрээр хайх',
            prefixIcon: Icon(Icons.search_rounded),
          ),
          onChanged: (value) => setState(() => _query = value),
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: categories.map((category) {
              final bool selected = category == _selectedCategory;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(category),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedCategory = category),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 20),
        ...filteredLessons.map(
          (lesson) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: LessonCard(
              lesson: lesson,
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutePaths.lessonDetail,
                arguments: lesson,
              ),
            ),
          ),
        ),
      ],
    );

    if (widget.embedded) {
      return SafeArea(child: content);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Онолын хичээл')),
      body: content,
    );
  }
}

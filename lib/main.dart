import 'package:driving_school_student_demo/routes/app_routes.dart';
import 'package:driving_school_student_demo/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const DrivingSchoolStudentApp());
}

class DrivingSchoolStudentApp extends StatelessWidget {
  const DrivingSchoolStudentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Жолооны сургалт',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      initialRoute: AppRoutePaths.splash,
    );
  }
}

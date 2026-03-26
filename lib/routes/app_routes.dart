import 'package:driving_school_student_demo/features/attendance/attendance_screen.dart';
import 'package:driving_school_student_demo/features/auth/login_screen.dart';
import 'package:driving_school_student_demo/features/course/my_course_screen.dart';
import 'package:driving_school_student_demo/features/exam/exam_readiness_screen.dart';
import 'package:driving_school_student_demo/features/home/home_shell.dart';
import 'package:driving_school_student_demo/features/lessons/lesson_detail_screen.dart';
import 'package:driving_school_student_demo/features/notifications/notifications_screen.dart';
import 'package:driving_school_student_demo/features/onboarding/onboarding_screen.dart';
import 'package:driving_school_student_demo/features/settings/settings_screen.dart';
import 'package:driving_school_student_demo/features/splash/splash_screen.dart';
import 'package:driving_school_student_demo/models/lesson.dart';
import 'package:flutter/material.dart';

class AppRoutePaths {
  const AppRoutePaths._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String home = '/home';
  static const String course = '/course';
  static const String lessonDetail = '/lesson-detail';
  static const String attendance = '/attendance';
  static const String exam = '/exam';
  static const String notifications = '/notifications';
  static const String settings = '/settings';
}

class AppRoutes {
  const AppRoutes._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutePaths.splash:
        return _materialRoute(const SplashScreen(), settings);
      case AppRoutePaths.onboarding:
        return _materialRoute(const OnboardingScreen(), settings);
      case AppRoutePaths.login:
        return _materialRoute(const LoginScreen(), settings);
      case AppRoutePaths.home:
        final int initialIndex = (settings.arguments as int?) ?? 0;
        return _materialRoute(HomeShell(initialIndex: initialIndex), settings);
      case AppRoutePaths.course:
        return _materialRoute(const MyCourseScreen(), settings);
      case AppRoutePaths.lessonDetail:
        final Lesson lesson = settings.arguments as Lesson;
        return _materialRoute(LessonDetailScreen(lesson: lesson), settings);
      case AppRoutePaths.attendance:
        return _materialRoute(const AttendanceScreen(), settings);
      case AppRoutePaths.exam:
        return _materialRoute(const ExamReadinessScreen(), settings);
      case AppRoutePaths.notifications:
        return _materialRoute(const NotificationsScreen(), settings);
      case AppRoutePaths.settings:
        return _materialRoute(const SettingsScreen(), settings);
      default:
        return _materialRoute(const SplashScreen(), settings);
    }
  }

  static PageRoute<dynamic> _materialRoute(
    Widget child,
    RouteSettings settings,
  ) {
    return PageRouteBuilder<dynamic>(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final Animation<Offset> offsetAnimation = Tween<Offset>(
          begin: const Offset(0.04, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));

        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: offsetAnimation, child: child),
        );
      },
    );
  }
}

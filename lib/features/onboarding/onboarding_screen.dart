import 'package:driving_school_student_demo/core/constants/app_colors.dart';
import 'package:driving_school_student_demo/core/constants/app_spacing.dart';
import 'package:driving_school_student_demo/routes/app_routes.dart';
import 'package:driving_school_student_demo/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<_SlideData> _slides = const [
    _SlideData(
      icon: Icons.menu_book_rounded,
      title: 'Онолоо ойлгомжтой сур',
      description: 'Замын дүрэм, тэмдэг, аюулгүй жолоодлогын агуулгаа хялбархан үзнэ.',
    ),
    _SlideData(
      icon: Icons.route_rounded,
      title: 'Жолоодлогын цагаа хяна',
      description: 'Практик хичээлийн хуваарь, багш, машин, явцын мэдээлэл бүгд нэг дор.',
    ),
    _SlideData(
      icon: Icons.verified_user_rounded,
      title: 'Шалгалтад итгэлтэй бэлд',
      description: 'Бэлэн байдлаа харж, сул талуудаа мэдээд дараагийн алхмаа тодорхойлоорой.',
    ),
  ];

  void _goToLogin() {
    Navigator.pushReplacementNamed(context, AppRoutePaths.login);
  }

  @override
  Widget build(BuildContext context) {
    final bool isLast = _currentIndex == _slides.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _goToLogin,
                  child: const Text('Алгасах'),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _slides.length,
                  onPageChanged: (index) => setState(() => _currentIndex = index),
                  itemBuilder: (context, index) {
                    final _SlideData slide = _slides[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 240,
                          height: 240,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(36),
                            gradient: const LinearGradient(
                              colors: [Color(0xFFEAF0FF), Color(0xFFDCE7FA)],
                            ),
                          ),
                          child: Icon(slide.icon, size: 96, color: AppColors.primary),
                        ),
                        const SizedBox(height: 40),
                        Text(
                          slide.title,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          slide.description,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _slides.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    width: _currentIndex == index ? 28 : 10,
                    height: 10,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: _currentIndex == index ? AppColors.primary : AppColors.border,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              PrimaryButton(
                label: isLast ? 'Эхлэх' : 'Дараах',
                onPressed: () {
                  if (isLast) {
                    _goToLogin();
                    return;
                  }
                  _controller.nextPage(
                    duration: const Duration(milliseconds: 280),
                    curve: Curves.easeOut,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SlideData {
  const _SlideData({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

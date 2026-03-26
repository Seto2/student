import 'package:driving_school_student_demo/core/constants/app_strings.dart';
import 'package:driving_school_student_demo/routes/app_routes.dart';
import 'package:driving_school_student_demo/widgets/app_card.dart';
import 'package:driving_school_student_demo/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController(text: '99112233');
  final TextEditingController _passwordController = TextEditingController(text: 'demo1234');

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _goHome() {
    Navigator.pushNamedAndRemoveUntil(context, AppRoutePaths.home, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Text('Тавтай морил', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 12),
              Text(
                'Жолооны сургалтын сурагчийн апп-д нэвтэрч өөрийн хуваарь, явцаа хараарай.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 28),
              const AppCard(
                child: Row(
                  children: [
                    Icon(Icons.phone_android_rounded),
                    SizedBox(width: 12),
                    Expanded(child: Text(AppStrings.demoLoginHint)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Утасны дугаар',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Нууц үг',
                  prefixIcon: Icon(Icons.lock_outline_rounded),
                ),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text('Нууц үг мартсан'),
                ),
              ),
              const SizedBox(height: 8),
              PrimaryButton(label: 'Нэвтрэх', onPressed: _goHome),
              const SizedBox(height: 14),
              PrimaryButton(
                label: 'Demo горимоор үзэх',
                isSecondary: true,
                onPressed: _goHome,
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: const Text('Бүртгүүлэх хүсэлт илгээх'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

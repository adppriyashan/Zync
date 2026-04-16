import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zync/src/features/auth/presentation/providers/auth_providers.dart';
import 'package:zync/src/core/theme/app_colors.dart';
import 'package:zync/src/core/theme/app_typography.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: AppColors.backgroundDark,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                // App Logo/Icon
                Center(
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: AppColors.primaryGradient,
                    ),
                    child: const Icon(Icons.flash_on, color: Colors.white, size: 50),
                  ).animate().scale(delay: 200.ms, duration: 600.ms, curve: Curves.bounceOut).shimmer(delay: 1.seconds),
                ),
                const SizedBox(height: 48),
                Text(
                  'Welcome Back',
                  style: AppTypography.h1.copyWith(color: AppColors.textPrimaryDark),
                ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.2),
                Text(
                  'Login to manage your smart home',
                  style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondaryDark),
                ).animate().fadeIn(delay: 600.ms).slideX(begin: -0.1),
                const SizedBox(height: 40),
                // Input Fields
                _buildTextField(
                  controller: _emailController,
                  label: 'Email Address',
                  icon: Icons.email_outlined,
                ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.1),
                const SizedBox(height: 20),
                _buildTextField(
                  controller: _passwordController,
                  label: 'Password',
                  icon: Icons.lock_outline,
                  isPassword: true,
                ).animate().fadeIn(delay: 1000.ms).slideY(begin: 0.1),
                const SizedBox(height: 24),
                // Login Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () => ref.read(authControllerProvider.notifier).login(
                          _emailController.text,
                          _passwordController.text,
                        ),
                    child: const Text('Login'),
                  ),
                ).animate().fadeIn(delay: 1200.ms).scale(begin: const Offset(0.9, 0.9)),
                const Spacer(flex: 2),
                Center(
                  child: TextButton(
                    onPressed: () => context.push('/register'),
                    child: const Text('Don\'t have an account? Sign Up'),
                  ),
                ).animate().fadeIn(delay: 1400.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppColors.textSecondaryDark),
        prefixIcon: Icon(icon, color: AppColors.primary),
        filled: true,
        fillColor: AppColors.surfaceDark,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }
}

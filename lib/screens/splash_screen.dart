import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/theme/app_colors.dart';
import '../blocs/auth/auth_bloc.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Re-check auth state after splash animation completes
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        final state = context.read<AuthBloc>().state;
        if (state is AuthAuthenticated) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const HomeScreen()),
          );
        } else if (state is AuthUnauthenticated || state is AuthError) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        // We will wait for the Future.delayed to trigger navigation 
        // to ensure the splash animation is seen.
      },
      child: Scaffold(
        body: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primaryGreenDark,
                AppColors.primaryGreen,
                AppColors.primaryGreenLight,
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 40,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: Image.asset(
                  'assets/logo.png',
                  width: 100,
                  height: 100,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.eco,
                      size: 80,
                      color: AppColors.primaryGreen,
                    );
                  },
                ),
              ).animate()
                  .scale(duration: 800.ms, curve: Curves.easeOutBack)
                  .fadeIn(duration: 800.ms)
                  .shimmer(delay: 800.ms, duration: 1500.ms),
              const SizedBox(height: 40),
              const Text(
                'Krishi Vikas',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: 1.5,
                ),
              ).animate()
                  .slideY(begin: 0.3, end: 0, duration: 600.ms, curve: Curves.easeOutQuad)
                  .fadeIn(duration: 600.ms),
              const SizedBox(height: 12),
              const Text(
                'Grow with Nature',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white70,
                  letterSpacing: 2,
                ),
              ).animate()
                  .slideY(begin: 0.3, end: 0, delay: 200.ms, duration: 600.ms, curve: Curves.easeOutQuad)
                  .fadeIn(delay: 200.ms, duration: 600.ms),
            ],
          ),
        ),
      ),
    );
  }
}
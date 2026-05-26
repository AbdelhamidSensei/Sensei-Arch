// ═══════════════════════════════════════════════════════════════════
// FILE:     welcome_screen.dart
// LAYER:    presentation
// PURPOSE:  First-time welcome screen with brand gradient background.
//
// PLAIN ENGLISH:
//   Shown to unauthenticated users after the splash screen. Features
//   the IDH brand gradient, an animated welcome illustration, the app
//   title, and a "Get Started" button that navigates to sign-in.
//   Auto-advances to /sign-in after 6 seconds if the user doesn't tap.
//
// WHO CREATES ME:
//   GoRouter (route '/welcome').
//
// WHO USES ME:
//   First-time users see this before signing in.
//
// WHAT I TALK TO:
//   GoRouter (navigation).
// ═══════════════════════════════════════════════════════════════════

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';


/// First-time welcome screen with brand gradient and auto-advance.
///
/// PLAIN ENGLISH: the "welcome mat" for new users. Shows the IDH
/// brand, an animated illustration, and a "Get Started" button.
/// Automatically advances to /sign-in after 6 seconds.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  Timer? _autoAdvanceTimer;
  late final AnimationController _animController;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();

    // Animated illustration controller
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    _scaleAnim = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.elasticOut),
    );
    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeIn),
    );
    _animController.forward();

    // Auto-advance after 6 seconds
    _autoAdvanceTimer = Timer(const Duration(seconds: 6), _goToSignIn);
  }

  void _goToSignIn() {
    if (!mounted) return;
    context.go('/sign-in');
  }

  @override
  void dispose() {
    _autoAdvanceTimer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.brandGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxxl),
            child: Column(
              children: [
                const SizedBox(height: AppSpacing.huge),

                // IDH logo
                Image.asset(
                  'assets/images/idh_logo.png',
                  width: 80,
                  height: 80,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.local_hospital,
                    size: 60,
                    color: AppColors.white,
                  ),
                ),

                const Spacer(flex: 2),

                // Animated welcome illustration
                AnimatedBuilder(
                  animation: _animController,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _fadeAnim.value,
                      child: Transform.scale(
                        scale: _scaleAnim.value,
                        child: child,
                      ),
                    );
                  },
                  child: Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.white.withValues(alpha: 0.15),
                    ),
                    child: const Center(
                      child: Text(
                        '\u{1F44B}',
                        style: TextStyle(fontSize: 80),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: AppSpacing.huge),

                // Title
                Text(
                  'Welcome to\nMY HR APP',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        color: AppColors.white,
                      ),
                ),

                const SizedBox(height: AppSpacing.md),

                // Subtitle
                Text(
                  'Your everyday companion at IDH',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.white.withValues(alpha: 0.85),
                      ),
                ),

                const Spacer(flex: 3),

                // Get Started button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      _autoAdvanceTimer?.cancel();
                      _goToSignIn();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.brandCrimson,
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.lg,
                      ),
                    ),
                    child: const Text('Get Started'),
                  ),
                ),

                const SizedBox(height: AppSpacing.huge),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

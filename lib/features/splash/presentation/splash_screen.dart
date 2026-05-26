// ═══════════════════════════════════════════════════════════════════
// FILE:     splash_screen.dart
// LAYER:    presentation
// PURPOSE:  IDH-branded splash screen with auth check and redirect.
//
// PLAIN ENGLISH:
//   Full-screen brandWine background with the IDH logo and a thin
//   animated progress indicator. After 1.5 seconds, checks if the
//   user has a mock auth token:
//     - true  → navigates to /home (Phase 3 changes this to /dashboard)
//     - false → navigates to /welcome
//
// WHO CREATES ME:
//   GoRouter (initial route '/').
//
// WHO USES ME:
//   First screen the user sees on every cold start.
//
// WHAT I TALK TO:
//   SecureTokenStore (auth check), GoRouter (navigation).
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/features/mood/di/mood_providers.dart';

/// IDH-branded splash screen with auth state check.
///
/// PLAIN ENGLISH: shows the IDH logo on a wine background for 1.5s,
/// then redirects based on whether the user is "logged in".
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));

    if (!mounted) return;

    final tokenStore = ref.read(secureTokenStoreProvider);
    final logger = ref.read(appLoggerProvider);

    // Seed mood history on first launch (uses shared_preferences flag).
    try {
      await ref.read(moodRepositoryProvider).seedMoodHistory();
    } catch (e) {
      logger.w('Mood seed failed', screen: 'SplashScreen', error: e);
    }

    final isAuthenticated = await tokenStore.hasMockAuthToken();

    if (!mounted) return;

    if (isAuthenticated) {
      logger.i('User authenticated, navigating to Dashboard', screen: 'SplashScreen');
      context.go('/dashboard');
    } else {
      logger.i('No auth token, navigating to Welcome', screen: 'SplashScreen');
      context.go('/welcome');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.brandWine,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // IDH logo placeholder
            Image.asset(
              'assets/images/idh_logo.png',
              width: 120,
              height: 120,
              errorBuilder: (_, _, _) => const Icon(
                Icons.local_hospital,
                size: 80,
                color: AppColors.white,
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            Text(
              'MY HR APP',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: AppSpacing.huge),
            // Thin animated progress indicator
            const SizedBox(
              width: 160,
              child: LinearProgressIndicator(
                color: AppColors.brandRose,
                backgroundColor: AppColors.brandCrimson,
                minHeight: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

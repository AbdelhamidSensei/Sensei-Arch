// ═══════════════════════════════════════════════════════════════════
// FILE:     sign_in_screen.dart
// LAYER:    presentation
// PURPOSE:  IDH-branded sign-in screen with gradient header, form card,
//           and mock auth flow via SignInViewModel.
//
// PLAIN ENGLISH:
//   The login page. Features a brandWine gradient header (top 35%)
//   with the IDH logo, a white rounded card overlapping the header
//   with username/password fields, and Sign In / Guest buttons.
//   Delegates all logic to SignInViewModel. Navigates to /home on
//   success (Phase 3 changes this to /dashboard).
//
// WHO CREATES ME:
//   GoRouter (route '/sign-in').
//
// WHO USES ME:
//   User lands here from Welcome or when the auth guard redirects.
//
// WHAT I TALK TO:
//   SignInViewModel (via Riverpod), GoRouter (navigation).
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_text_field.dart';
import 'package:sensei/features/auth/di/auth_providers.dart';

/// IDH-branded sign-in screen.
///
/// PLAIN ENGLISH: gradient header + white card with login form.
/// All auth logic lives in the ViewModel — this widget only draws
/// pixels and listens for success to navigate.
class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _usernameController = TextEditingController(
    text: 'ahmed.hassan@idhholding.com',
  );
  final _passwordController = TextEditingController(text: 'password');
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final uiState = ref.watch(signInViewModelProvider);
    final viewModel = ref.read(signInViewModelProvider.notifier);

    // Listen for success and navigate
    ref.listen(signInViewModelProvider, (prev, next) {
      if (next.isSuccess) {
        context.go('/dashboard');
      }
      if (next.errorMessage != null && prev?.errorMessage != next.errorMessage) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.errorMessage!)),
        );
      }
    });

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ─── Gradient header (top 35%) ─────────────────────
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + AppSpacing.xxl,
                bottom: AppSpacing.huge + 20, // extra space for card overlap
              ),
              decoration: const BoxDecoration(gradient: AppColors.brandGradient),
              child: Column(
                children: [
                  // IDH logo
                  Image.asset(
                    'assets/images/idh_logo.png',
                    width: 72,
                    height: 72,
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.local_hospital,
                      size: 56,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'Sign in',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          color: AppColors.white,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Welcome back to MY HR APP',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white.withValues(alpha: 0.85),
                        ),
                  ),
                ],
              ),
            ),

            // ─── White card (overlapping header by 20px) ───────
            Transform.translate(
              offset: const Offset(0, -20),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                padding: const EdgeInsets.all(AppSpacing.xxl),
                decoration: BoxDecoration(
                  color: AppColors.surfaceCard,
                  borderRadius: BorderRadius.circular(AppRadii.card),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x15000000),
                      blurRadius: 24,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Username
                    IdhTextField(
                      controller: _usernameController,
                      label: 'Username',
                      hint: 'Enter your email',
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    // Password
                    IdhTextField(
                      controller: _passwordController,
                      label: 'Password',
                      hint: 'Enter your password',
                      obscureText: _obscurePassword,
                      prefixIcon: Icons.lock_outlined,
                      textInputAction: TextInputAction.done,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),

                    // Forgot Password
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Contact IT Helpdesk'),
                            ),
                          );
                        },
                        child: Text(
                          'Forgot Password?',
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.brandCrimson,
                                  ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    // Sign In button
                    IdhButton.primary(
                      label: 'Sign In',
                      isExpanded: true,
                      isLoading: uiState.isLoading,
                      onPressed: uiState.isLoading
                          ? null
                          : () => viewModel.signIn(
                                _usernameController.text,
                                _passwordController.text,
                              ),
                    ),
                    const SizedBox(height: AppSpacing.md),

                    // Continue as Guest
                    IdhButton.ghost(
                      label: 'Continue as Guest',
                      isExpanded: true,
                      onPressed:
                          uiState.isLoading ? null : viewModel.signInAsGuest,
                    ),
                  ],
                ),
              ),
            ),

            // ─── Footer ────────────────────────────────────────
            const SizedBox(height: AppSpacing.lg),
            Text(
              'v1.0.0 \u00B7 IDH \u00A9 2026',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.textMuted,
                  ),
            ),
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }
}

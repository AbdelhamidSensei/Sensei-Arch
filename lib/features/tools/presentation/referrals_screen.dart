// ═══════════════════════════════════════════════════════════════════
// FILE:     referrals_screen.dart
// LAYER:    presentation
// PURPOSE:  Employee referral form with validation, confetti on
//           submit, and +100 gamification points.
//
// PLAIN ENGLISH:
//   A form screen for referring job candidates. Fields: Candidate
//   Name (required), Email (required, email format), Phone, Position,
//   LinkedIn URL, Why-recommend (multi-line, min 20 chars). Submit
//   triggers confetti animation, awards +100 pts, and resets the form.
//
// WHO CREATES ME:
//   GoRouter at /tools/referrals.
//
// WHO USES ME:
//   Tools hub's "Referrals" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_text_field.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';

/// Referrals screen — candidate referral form with gamification.
class ReferralsScreen extends ConsumerStatefulWidget {
  const ReferralsScreen({super.key});

  @override
  ConsumerState<ReferralsScreen> createState() => _ReferralsScreenState();
}

class _ReferralsScreenState extends ConsumerState<ReferralsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtl = TextEditingController();
  final _emailCtl = TextEditingController();
  final _phoneCtl = TextEditingController();
  final _positionCtl = TextEditingController();
  final _linkedInCtl = TextEditingController();
  final _reasonCtl = TextEditingController();
  late final ConfettiController _confetti;
  bool _submitted = false;

  // Validation error strings (managed manually since IdhTextField
  // doesn't wrap a TextFormField)
  String? _nameError;
  String? _emailError;
  String? _reasonError;

  @override
  void initState() {
    super.initState();
    _confetti = ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _nameCtl.dispose();
    _emailCtl.dispose();
    _phoneCtl.dispose();
    _positionCtl.dispose();
    _linkedInCtl.dispose();
    _reasonCtl.dispose();
    _confetti.dispose();
    super.dispose();
  }

  bool _validate() {
    bool valid = true;
    setState(() {
      // Name
      if (_nameCtl.text.trim().isEmpty) {
        _nameError = 'Candidate name is required';
        valid = false;
      } else {
        _nameError = null;
      }

      // Email
      final email = _emailCtl.text.trim();
      if (email.isEmpty) {
        _emailError = 'Email is required';
        valid = false;
      } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(email)) {
        _emailError = 'Enter a valid email address';
        valid = false;
      } else {
        _emailError = null;
      }

      // Reason
      if (_reasonCtl.text.trim().length < 20) {
        _reasonError = 'Please write at least 20 characters';
        valid = false;
      } else {
        _reasonError = null;
      }
    });
    return valid;
  }

  Future<void> _submit() async {
    if (!_validate()) return;

    await ref
        .read(gamificationRepositoryProvider)
        .addPoints(100, reason: 'referral_submitted');

    _confetti.play();

    setState(() => _submitted = true);

    // Reset form after a brief pause
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _submitted = false;
          _nameCtl.clear();
          _emailCtl.clear();
          _phoneCtl.clear();
          _positionCtl.clear();
          _linkedInCtl.clear();
          _reasonCtl.clear();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Refer a Candidate'),
      body: Stack(
        children: [
          if (_submitted)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xxl),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle,
                        color: AppColors.success, size: 64),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      'Referral Submitted!',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      '+100 pts earned. Thank you for helping IDH grow!',
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(color: AppColors.textSecondary),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ).animate().fadeIn(duration: 500.ms).scale(
                      begin: const Offset(0.95, 0.95),
                      end: const Offset(1, 1),
                    ),
              ),
            )
          else
            Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  // Hero
                  Container(
                    decoration: BoxDecoration(
                      gradient: AppColors.softGradient,
                      borderRadius:
                          BorderRadius.circular(AppRadii.card),
                    ),
                    padding: const EdgeInsets.all(AppSpacing.xxl),
                    child: Column(
                      children: [
                        const Icon(Icons.person_add,
                            color: AppColors.white, size: 36),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Refer & Earn',
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(color: AppColors.white),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Know someone great? Refer them to IDH and earn '
                          '100 points. If they get hired, you receive an '
                          'EGP 2,500 bonus!',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: AppColors.white
                                    .withValues(alpha: 0.9),
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 350.ms).slideY(
                      begin: 0.04, end: 0),

                  const SizedBox(height: AppSpacing.xxl),

                  // Name (required)
                  Text('Candidate Name *',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  IdhTextField(
                    controller: _nameCtl,
                    hint: 'Ahmed Hassan',
                    errorText: _nameError,
                    onChanged: (_) {
                      if (_nameError != null) {
                        setState(() => _nameError = null);
                      }
                    },
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Email (required)
                  Text('Email Address *',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  IdhTextField(
                    controller: _emailCtl,
                    hint: 'ahmed.hassan@email.com',
                    keyboardType: TextInputType.emailAddress,
                    errorText: _emailError,
                    onChanged: (_) {
                      if (_emailError != null) {
                        setState(() => _emailError = null);
                      }
                    },
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Phone (optional)
                  Text('Phone Number',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  IdhTextField(
                    controller: _phoneCtl,
                    hint: '+20 10 1234 5678',
                    keyboardType: TextInputType.phone,
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Position (optional)
                  Text('Position Applied For',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  IdhTextField(
                    controller: _positionCtl,
                    hint: 'Lab Technician, IT Specialist, etc.',
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // LinkedIn (optional)
                  Text('LinkedIn Profile URL',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  IdhTextField(
                    controller: _linkedInCtl,
                    hint: 'https://linkedin.com/in/...',
                    keyboardType: TextInputType.url,
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Reason (required, min 20 chars)
                  Text('Why do you recommend this person? *',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  IdhTextField(
                    controller: _reasonCtl,
                    hint:
                        'Please share why you think this person would be a great fit for IDH...',
                    maxLines: 5,
                    errorText: _reasonError,
                    onChanged: (_) {
                      if (_reasonError != null) {
                        setState(() => _reasonError = null);
                      }
                    },
                  ),

                  const SizedBox(height: AppSpacing.xxl),

                  IdhButton.primary(
                    label: 'Submit Referral (+100 pts)',
                    icon: Icons.send,
                    isExpanded: true,
                    onPressed: _submit,
                  ),

                  const SizedBox(height: AppSpacing.huge),
                ],
              ),
            ),

          // Confetti overlay
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confetti,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [
                AppColors.brandCrimson,
                AppColors.brandRose,
                AppColors.gold,
                AppColors.success,
              ],
            ),
          ),
        ],
      ),
    );
  }
}

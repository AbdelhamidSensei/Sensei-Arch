// ═══════════════════════════════════════════════════════════════════
// FILE:     coming_soon_card.dart
// LAYER:    core/widgets
// PURPOSE:  Friendly placeholder for features not yet implemented.
//
// PLAIN ENGLISH:
//   Every dashboard tile must navigate SOMEWHERE — no dead taps. If
//   the destination isn't built yet, route to a screen wrapping this
//   widget. Shows a construction icon, "Coming soon" message, and a
//   back button.
//
// WHO CREATES ME:
//   Temporary routes for features under construction.
//
// WHO USES ME:
//   Router placeholder screens until the real feature ships.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_button.dart';

/// A placeholder screen for not-yet-implemented features.
///
/// PLAIN ENGLISH: the friendly "we're working on it" screen. Shows
/// a construction icon, a message, and a back button. Used as a
/// temporary route destination until the real feature is built.
class ComingSoonCard extends StatelessWidget {
  /// Creates a [ComingSoonCard].
  ///
  /// [featureName] — the name of the upcoming feature.
  const ComingSoonCard({
    super.key,
    this.featureName,
  });

  /// The name of the feature coming soon.
  final String? featureName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(featureName ?? 'Coming Soon'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '\u{1F6A7}',
                style: TextStyle(fontSize: 64),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                featureName != null
                    ? '$featureName is coming soon!'
                    : 'Coming soon!',
                style: Theme.of(context).textTheme.headlineLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'We\'re working on something great. Stay tuned!',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textMuted,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xxxl),
              IdhButton.secondary(
                label: 'Go Back',
                icon: Icons.arrow_back,
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

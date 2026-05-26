import 'dart:math';

import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/idh_text_field.dart';
import 'package:sensei/features/speakup/data/local/dao/speakup_dao.dart';

const _categories = ['Harassment', 'Safety', 'Ethics', 'Operations', 'Other'];

/// SpeakUp anonymous submission screen.
class SpeakupScreen extends ConsumerStatefulWidget {
  const SpeakupScreen({super.key});

  @override
  ConsumerState<SpeakupScreen> createState() => _SpeakupScreenState();
}

class _SpeakupScreenState extends ConsumerState<SpeakupScreen> {
  String _category = _categories.first;
  final _bodyController = TextEditingController();
  bool _submitted = false;
  String? _reference;

  @override
  void dispose() {
    _bodyController.dispose();
    super.dispose();
  }

  String _generateReference() {
    final rng = Random();
    final hex = rng.nextInt(0xFFFF).toRadixString(16).toUpperCase().padLeft(4, '0');
    return 'SPK-$hex';
  }

  Future<void> _submit() async {
    final ref_ = _generateReference();
    final dao = SpeakupDao(ref.read(appDatabaseProvider));
    await dao.insertSubmission(
      SpeakupSubmissionsTableCompanion(
        reference: Value(ref_),
        category: Value(_category),
        body: Value(_bodyController.text),
        submittedAt: Value(DateTime.now()),
      ),
    );
    setState(() {
      _submitted = true;
      _reference = ref_;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_submitted) {
      return Scaffold(
        appBar: const IdhAppBar.surface(title: 'SpeakUp'),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: IdhCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle, color: AppColors.success, size: 64),
                  const SizedBox(height: AppSpacing.lg),
                  Text('Thank you', style: Theme.of(context).textTheme.headlineLarge),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Your submission has been recorded anonymously.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: AppColors.accentSoftBg,
                      borderRadius: BorderRadius.circular(AppRadii.md),
                    ),
                    child: Column(
                      children: [
                        Text('Reference Number', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textMuted)),
                        const SizedBox(height: AppSpacing.xs),
                        Text(_reference!, style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: AppColors.brandCrimson, fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Keep this reference for follow-up.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textMuted),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  IdhButton.primary(
                    label: 'Done',
                    isExpanded: true,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'SpeakUp'),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          // Reassuring header
          Container(
            decoration: BoxDecoration(
              gradient: AppColors.softGradient,
              borderRadius: BorderRadius.circular(AppRadii.card),
            ),
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Column(
              children: [
                const Icon(Icons.shield, color: AppColors.white, size: 36),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Your voice matters',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.white),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Submissions are completely anonymous. We cannot trace who submitted what.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.white.withValues(alpha: 0.9)),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.xxl),

          // Category dropdown
          Text('Category', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          DropdownButtonFormField<String>(
            initialValue: _category,
            decoration: const InputDecoration(border: OutlineInputBorder()),
            items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
            onChanged: (val) => setState(() => _category = val ?? _categories.first),
          ),

          const SizedBox(height: AppSpacing.xxl),

          // Body
          Text('Describe your concern', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          IdhTextField(
            controller: _bodyController,
            hint: 'Please describe the situation in as much detail as you feel comfortable sharing...',
            maxLines: 8,
          ),

          const SizedBox(height: AppSpacing.lg),

          // Attach file (decorative)
          OutlinedButton.icon(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('File attachment coming soon')),
            ),
            icon: const Icon(Icons.attach_file),
            label: const Text('Attach File (Optional)'),
          ),

          const SizedBox(height: AppSpacing.xxl),

          IdhButton.primary(
            label: 'Submit Anonymously',
            icon: Icons.send,
            isExpanded: true,
            onPressed: _bodyController.text.trim().length >= 10 ? _submit : null,
          ),

          const SizedBox(height: AppSpacing.huge),
        ],
      ),
    );
  }
}

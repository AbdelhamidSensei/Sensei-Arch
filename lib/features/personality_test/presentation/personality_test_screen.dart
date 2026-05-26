import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/progress_pill.dart';

const _questions = [
  _PQuestion('When solving a problem, you prefer to:', ['Analyze data and facts', 'Brainstorm creative solutions', 'Ask the team for input', 'Follow proven procedures']),
  _PQuestion('At a team event, you\'re most likely to:', ['Network with new people', 'Share innovative ideas', 'Support and encourage others', 'Organize the logistics']),
  _PQuestion('Your ideal work environment is:', ['Collaborative and social', 'Flexible and creative', 'Structured and predictable', 'Results-driven and fast']),
  _PQuestion('When you receive feedback, you:', ['Appreciate the honesty', 'Look for the bigger picture', 'Consider how it affects the team', 'Create an action plan immediately']),
  _PQuestion('Your greatest strength is:', ['Building relationships', 'Thinking outside the box', 'Inspiring and motivating others', 'Getting things done efficiently']),
  _PQuestion('Under pressure, you tend to:', ['Rally the team together', 'Find unconventional solutions', 'Stay calm and reassure others', 'Focus on priorities and execute']),
  _PQuestion('You feel most accomplished when:', ['You\'ve helped someone grow', 'You\'ve created something new', 'The team achieves a shared goal', 'You\'ve exceeded a target']),
  _PQuestion('Others describe you as:', ['Warm and approachable', 'Innovative and bold', 'Reliable and supportive', 'Focused and determined']),
];

const _archetypes = [
  _Archetype('Connector', Icons.people, AppColors.info, 'You thrive on relationships and communication. At IDH, you\'re the glue that holds teams together — always knowing the right person to call and making everyone feel heard.'),
  _Archetype('Visionary', Icons.lightbulb, AppColors.gold, 'You see possibilities others miss. Your creative thinking drives innovation at IDH — from process improvements to patient experience enhancements.'),
  _Archetype('Guardian', Icons.shield, AppColors.success, 'You\'re the steady hand in any storm. Your reliability and empathy make you a pillar of support for colleagues and patients alike.'),
  _Archetype('Builder', Icons.construction, AppColors.brandCrimson, 'Results are your language. You set ambitious targets and achieve them. IDH\'s growth story is built by people like you.'),
];

/// Personality test — 8-question flow → archetype result.
class PersonalityTestScreen extends StatefulWidget {
  const PersonalityTestScreen({super.key});

  @override
  State<PersonalityTestScreen> createState() => _PersonalityTestScreenState();
}

class _PersonalityTestScreenState extends State<PersonalityTestScreen> {
  bool _started = false;
  int _current = 0;
  final _answers = <int>[];
  _Archetype? _result;

  void _selectAnswer(int optionIndex) {
    _answers.add(optionIndex);
    if (_current < _questions.length - 1) {
      setState(() => _current++);
    } else {
      _calculateResult();
    }
  }

  void _calculateResult() {
    // Tally: option 0 = Connector, 1 = Visionary, 2 = Guardian, 3 = Builder
    final counts = [0, 0, 0, 0];
    for (final a in _answers) {
      counts[a]++;
    }
    var maxIdx = 0;
    for (var i = 1; i < 4; i++) {
      if (counts[i] > counts[maxIdx]) maxIdx = i;
    }
    setState(() => _result = _archetypes[maxIdx]);
  }

  @override
  Widget build(BuildContext context) {
    if (_result != null) return _buildResult(context);
    if (!_started) return _buildIntro(context);
    return _buildQuestion(context);
  }

  Widget _buildIntro(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Personality Test'),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.psychology, size: 64, color: AppColors.brandCrimson),
              const SizedBox(height: AppSpacing.xxl),
              Text('Discover Your Archetype', style: Theme.of(context).textTheme.headlineLarge, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Answer 8 quick questions to find out what makes you unique at IDH. Are you a Connector, Visionary, Guardian, or Builder?',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.huge),
              IdhButton.primary(
                label: 'Start',
                icon: Icons.play_arrow,
                isExpanded: true,
                onPressed: () => setState(() => _started = true),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final q = _questions[_current];
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Personality Test'),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProgressPill(value: (_current + 1) / _questions.length),
            const SizedBox(height: AppSpacing.sm),
            Text('${_current + 1} of ${_questions.length}', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textMuted)),
            const SizedBox(height: AppSpacing.xxl),
            Text(q.prompt, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.xxl),
            ...q.options.asMap().entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: IdhCard(
                  onTap: () => _selectAnswer(entry.key),
                  child: Text(entry.value, style: Theme.of(context).textTheme.bodyLarge),
                ),
              ).animate().fadeIn(duration: 300.ms, delay: (60 * entry.key).ms);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildResult(BuildContext context) {
    final r = _result!;
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Your Result'),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: r.color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(r.icon, size: 48, color: r.color),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text('You are a', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary)),
              Text(r.name, style: Theme.of(context).textTheme.displayLarge?.copyWith(color: r.color, fontWeight: FontWeight.w800)),
              const SizedBox(height: AppSpacing.lg),
              Container(
                padding: const EdgeInsets.all(AppSpacing.xxl),
                decoration: BoxDecoration(
                  color: AppColors.surfaceCard,
                  borderRadius: BorderRadius.circular(AppRadii.card),
                ),
                child: Text(r.description, style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6), textAlign: TextAlign.center),
              ),
              const SizedBox(height: AppSpacing.huge),
              IdhButton.primary(
                label: 'Done',
                isExpanded: true,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ).animate().fadeIn(duration: 500.ms).scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1)),
        ),
      ),
    );
  }
}

class _PQuestion {
  const _PQuestion(this.prompt, this.options);
  final String prompt;
  final List<String> options;
}

class _Archetype {
  const _Archetype(this.name, this.icon, this.color, this.description);
  final String name;
  final IconData icon;
  final Color color;
  final String description;
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/quiz_runner.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';

const _questions = [
  QuizQuestion(prompt: 'What year was IDH founded?', options: ['1979', '1995', '2004', '2013'], correctIndex: 1),
  QuizQuestion(prompt: 'How many branches does IDH operate?', options: ['60', '87', '120', '200'], correctIndex: 1),
  QuizQuestion(prompt: 'What is IDH\'s headquarters location?', options: ['Maadi', 'Smart Village', 'New Cairo', 'Heliopolis'], correctIndex: 1),
  QuizQuestion(prompt: 'What is IDH\'s core value related to patient care?', options: ['Speed First', 'Accuracy & Compassion', 'Profit Maximization', 'Automation'], correctIndex: 1),
  QuizQuestion(prompt: 'How many employees does IDH have approximately?', options: ['1,000', '3,000', '5,000', '10,000'], correctIndex: 2),
  QuizQuestion(prompt: 'What is IDH\'s flagship community health event?', options: ['Marathon Day', 'Health Awareness Day', 'Science Fair', 'Blood Drive'], correctIndex: 1),
  QuizQuestion(prompt: 'Which region did IDH expand to most recently?', options: ['Upper Egypt', 'Delta', 'Canal', 'Western Desert'], correctIndex: 0),
  QuizQuestion(prompt: 'What AI technology did IDH adopt in 2025?', options: ['Chatbot', 'AI Pathology', 'Robot Nurses', 'Self-driving Labs'], correctIndex: 1),
  QuizQuestion(prompt: 'What is the name of IDH\'s leadership program?', options: ['Fast Track', 'Leadership Academy', 'Manager Boot Camp', 'CEO School'], correctIndex: 1),
  QuizQuestion(prompt: 'What is IDH\'s patient satisfaction score?', options: ['78%', '85%', '94%', '99%'], correctIndex: 2),
];

/// Culture Quest — IDH knowledge quiz.
class CultureQuestScreen extends ConsumerWidget {
  const CultureQuestScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Culture Quest'),
      body: QuizRunner(
        questions: _questions,
        title: 'Culture Quest',
        rewardPoints: 30,
        onComplete: () {
          ref.read(gamificationRepositoryProvider).addPoints(30, reason: 'culture_quest');
        },
      ),
    );
  }
}

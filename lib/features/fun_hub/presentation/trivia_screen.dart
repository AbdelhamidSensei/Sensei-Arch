import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/quiz_runner.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';

const _questions = [
  QuizQuestion(prompt: 'What is the most common blood type worldwide?', options: ['A+', 'B+', 'O+', 'AB+'], correctIndex: 2),
  QuizQuestion(prompt: 'Which organ filters blood in the human body?', options: ['Liver', 'Kidneys', 'Heart', 'Lungs'], correctIndex: 1),
  QuizQuestion(prompt: 'What does HbA1c measure?', options: ['Iron levels', 'Blood sugar over 3 months', 'Cholesterol', 'Vitamin D'], correctIndex: 1),
  QuizQuestion(prompt: 'How many bones does an adult human have?', options: ['186', '206', '226', '256'], correctIndex: 1),
  QuizQuestion(prompt: 'What is the capital of Egypt?', options: ['Alexandria', 'Luxor', 'Cairo', 'Aswan'], correctIndex: 2),
  QuizQuestion(prompt: 'Which vitamin is produced when skin is exposed to sunlight?', options: ['A', 'B12', 'C', 'D'], correctIndex: 3),
  QuizQuestion(prompt: 'What percentage of the human body is water?', options: ['40%', '50%', '60%', '70%'], correctIndex: 2),
  QuizQuestion(prompt: 'The Great Pyramid of Giza was built for which pharaoh?', options: ['Ramesses II', 'Tutankhamun', 'Khufu', 'Hatshepsut'], correctIndex: 2),
  QuizQuestion(prompt: 'What is the normal resting heart rate for adults?', options: ['40-60 bpm', '60-100 bpm', '100-120 bpm', '120-140 bpm'], correctIndex: 1),
  QuizQuestion(prompt: 'Which Egyptian city is known as the "Bride of the Mediterranean"?', options: ['Port Said', 'Alexandria', 'Damietta', 'Suez'], correctIndex: 1),
];

/// Trivia — general knowledge + medical quiz with timer.
class TriviaScreen extends ConsumerWidget {
  const TriviaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Trivia Challenge'),
      body: QuizRunner(
        questions: _questions,
        title: 'Trivia Challenge',
        rewardPoints: 40,
        withTimer: true,
        onComplete: () {
          ref.read(gamificationRepositoryProvider).addPoints(40, reason: 'trivia');
        },
      ),
    );
  }
}

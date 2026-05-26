// ═══════════════════════════════════════════════════════════════════
// FILE:     mock_surveys.dart
// LAYER:    data/remote/mock
// PURPOSE:  Hardcoded survey data for the prototype demo.
//
// PLAIN ENGLISH:
//   Realistic IDH-flavored surveys covering engagement, office
//   environment, management review, and wellbeing. Each survey has
//   5 questions with mixed types (rating, multipleChoice, text).
//
// WHO CREATES ME:
//   Nobody — compile-time constants.
//
// WHO USES ME:
//   SurveysApi returns these after a 400ms delay.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/features/surveys/data/remote/dto/survey_dto.dart';
import 'package:sensei/features/surveys/data/remote/dto/survey_question_dto.dart';

/// Mock survey data for the prototype.
abstract final class MockSurveys {
  static List<SurveyDto> get all => [
        SurveyDto(
          id: 1,
          title: 'Q4 Engagement Survey',
          description:
              'Help us understand how you feel about your work environment, '
              'team collaboration, and growth opportunities at IDH. Your '
              'honest feedback shapes our 2027 people strategy.',
          estimatedMinutes: 8,
          deadline: '2026-06-30T23:59:59.000Z',
          questions: const [
            SurveyQuestionDto(
              id: 101,
              prompt: 'How satisfied are you with your overall work '
                  'experience at IDH this quarter?',
              questionType: 'rating',
            ),
            SurveyQuestionDto(
              id: 102,
              prompt: 'Which area do you feel IDH should invest in most?',
              questionType: 'multipleChoice',
              options: [
                'Career development programs',
                'Workplace facilities',
                'Team building activities',
                'Compensation & benefits',
                'Work-life balance initiatives',
              ],
            ),
            SurveyQuestionDto(
              id: 103,
              prompt: 'How well does your direct manager support your '
                  'professional growth?',
              questionType: 'rating',
            ),
            SurveyQuestionDto(
              id: 104,
              prompt: 'How likely are you to recommend IDH as a great '
                  'place to work to a friend?',
              questionType: 'rating',
            ),
            SurveyQuestionDto(
              id: 105,
              prompt: 'What one thing would you change about your daily '
                  'work experience at IDH?',
              questionType: 'text',
              isRequired: false,
            ),
          ],
        ),
        SurveyDto(
          id: 2,
          title: 'Office Environment Feedback',
          description:
              'We are upgrading branch facilities across Egypt. Tell us '
              'what matters most — from lab equipment to breakroom comfort '
              'to parking. Your input drives real improvements.',
          estimatedMinutes: 5,
          deadline: '2026-07-15T23:59:59.000Z',
          questions: const [
            SurveyQuestionDto(
              id: 201,
              prompt: 'How would you rate the cleanliness and maintenance '
                  'of your branch?',
              questionType: 'rating',
            ),
            SurveyQuestionDto(
              id: 202,
              prompt: 'Which facility improvement would have the biggest '
                  'impact on your workday?',
              questionType: 'multipleChoice',
              options: [
                'Better breakroom / kitchen area',
                'Upgraded lab equipment',
                'More parking spaces',
                'Improved air conditioning',
                'Quiet rooms for focused work',
              ],
            ),
            SurveyQuestionDto(
              id: 203,
              prompt: 'How satisfied are you with the IT equipment '
                  'provided (computer, printer, scanner)?',
              questionType: 'rating',
            ),
            SurveyQuestionDto(
              id: 204,
              prompt: 'Does your branch have adequate safety and '
                  'emergency equipment?',
              questionType: 'multipleChoice',
              options: [
                'Yes, fully equipped',
                'Mostly, but some items are missing',
                'No, significant gaps exist',
                'I am not sure',
              ],
            ),
            SurveyQuestionDto(
              id: 205,
              prompt: 'Describe any specific facility issue you would '
                  'like addressed at your branch.',
              questionType: 'text',
              isRequired: false,
            ),
          ],
        ),
        SurveyDto(
          id: 3,
          title: 'Management 360 Review',
          description:
              'Anonymous feedback on your department leadership. Results '
              'are aggregated — no individual responses are shared. Help '
              'our managers grow by being candid and constructive.',
          estimatedMinutes: 10,
          deadline: '2026-06-20T23:59:59.000Z',
          questions: const [
            SurveyQuestionDto(
              id: 301,
              prompt: 'How effectively does your manager communicate '
                  'goals and expectations?',
              questionType: 'rating',
            ),
            SurveyQuestionDto(
              id: 302,
              prompt: 'How often does your manager provide constructive '
                  'feedback on your work?',
              questionType: 'multipleChoice',
              options: [
                'Weekly',
                'Bi-weekly',
                'Monthly',
                'Quarterly',
                'Rarely or never',
              ],
            ),
            SurveyQuestionDto(
              id: 303,
              prompt: 'How well does your manager handle conflict '
                  'within the team?',
              questionType: 'rating',
            ),
            SurveyQuestionDto(
              id: 304,
              prompt: 'Does your manager recognize and appreciate '
                  'good work?',
              questionType: 'rating',
            ),
            SurveyQuestionDto(
              id: 305,
              prompt: 'What is one thing your manager could do '
                  'differently to better support the team?',
              questionType: 'text',
            ),
          ],
        ),
        SurveyDto(
          id: 4,
          title: 'Wellbeing Pulse Check',
          description:
              'A quick check-in on your physical and mental wellbeing. '
              'IDH is launching new wellness programs in Q3 — your answers '
              'help us prioritize what matters most to you.',
          estimatedMinutes: 4,
          deadline: '2026-08-01T23:59:59.000Z',
          questions: const [
            SurveyQuestionDto(
              id: 401,
              prompt: 'How would you rate your overall stress level '
                  'at work this month?',
              questionType: 'rating',
            ),
            SurveyQuestionDto(
              id: 402,
              prompt: 'Which wellness initiative would you be most '
                  'likely to participate in?',
              questionType: 'multipleChoice',
              options: [
                'On-site yoga / meditation sessions',
                'Mental health counseling (confidential)',
                'Fitness challenges with rewards',
                'Nutrition workshops',
                'Flexible work hours for wellbeing',
              ],
            ),
            SurveyQuestionDto(
              id: 403,
              prompt: 'How many hours of sleep do you typically get '
                  'on work nights?',
              questionType: 'multipleChoice',
              options: [
                'Less than 5 hours',
                '5-6 hours',
                '6-7 hours',
                '7-8 hours',
                'More than 8 hours',
              ],
            ),
            SurveyQuestionDto(
              id: 404,
              prompt: 'How satisfied are you with your current '
                  'work-life balance?',
              questionType: 'rating',
            ),
            SurveyQuestionDto(
              id: 405,
              prompt: 'Is there anything specific affecting your '
                  'wellbeing that you would like HR to know about?',
              questionType: 'text',
              isRequired: false,
            ),
          ],
        ),
      ];
}

// ═══════════════════════════════════════════════════════════════════
// FILE:     mock_recognition.dart
// LAYER:    data/remote/mock
// PURPOSE:  Hardcoded top performer data for the prototype demo.
//
// WHO USES ME:
//   RecognitionApi returns these after a 400ms delay.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/features/recognition/data/remote/dto/top_performer_dto.dart';

/// Mock recognition data for the prototype.
abstract final class MockRecognition {
  /// Employee of the month — always first in the list.
  static const employeeOfTheMonth = TopPerformerDto(
    id: 1,
    employeeName: 'Mariam Adel',
    role: 'Senior Lab Technician',
    branch: 'Maadi',
    photoUrl: 'https://i.pravatar.cc/300?img=5',
    monthlyPoints: 2450,
    achievement:
        'Maintained a 99.8% accuracy rate while handling the highest sample volume in the network. Recognized for exceptional patient care and mentoring 3 junior technicians. Stayed late on multiple occasions to rush-process critical pediatric results.',
  );

  static List<TopPerformerDto> get all => [
        employeeOfTheMonth,
        const TopPerformerDto(
          id: 2,
          employeeName: 'Youssef Ibrahim',
          role: 'Branch Manager',
          branch: 'Heliopolis',
          photoUrl: 'https://i.pravatar.cc/300?img=8',
          monthlyPoints: 2180,
          achievement:
              'Led Heliopolis to highest patient satisfaction scores in the network (97%) for three consecutive months.',
        ),
        const TopPerformerDto(
          id: 3,
          employeeName: 'Nour El-Sayed',
          role: 'Regional Director',
          branch: 'Alexandria-Smouha',
          photoUrl: 'https://i.pravatar.cc/300?img=9',
          monthlyPoints: 2050,
          achievement:
              'Successfully managed the Alexandria branch renovation while maintaining zero disruption to patient services.',
        ),
        const TopPerformerDto(
          id: 4,
          employeeName: 'Karim Mostafa',
          role: 'IT Support Lead',
          branch: 'Zagazig',
          photoUrl: 'https://i.pravatar.cc/300?img=11',
          monthlyPoints: 1920,
          achievement:
              'Deployed the new ticketing system across 15 branches ahead of schedule with 99.5% uptime.',
        ),
        const TopPerformerDto(
          id: 5,
          employeeName: 'Salma Abdelrahman',
          role: 'Senior Doctor',
          branch: 'New Cairo',
          photoUrl: 'https://i.pravatar.cc/300?img=16',
          monthlyPoints: 1870,
          achievement:
              'Published groundbreaking research on early cancer detection, bringing national recognition to IDH.',
        ),
      ];
}

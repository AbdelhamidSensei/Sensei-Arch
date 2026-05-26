// ═══════════════════════════════════════════════════════════════════
// FILE:     mock_events.dart
// LAYER:    data/remote/mock
// PURPOSE:  Hardcoded event data for the prototype demo.
//
// PLAIN ENGLISH:
//   Realistic IDH-flavored events. 8 entries covering town halls,
//   branch openings, health campaigns, celebrations, and training.
//
// WHO CREATES ME:
//   Nobody — compile-time constants.
//
// WHO USES ME:
//   EventsApi returns these after a 400ms delay.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/features/events/data/remote/dto/event_dto.dart';

/// Mock event data for the prototype.
abstract final class MockEvents {
  static List<EventDto> get all => [
        const EventDto(
          id: 1,
          title: 'Q1 Town Hall',
          description:
              'Join our quarterly town hall meeting where leadership shares the company\'s Q1 performance, upcoming strategic initiatives, and celebrates team achievements.\n\nAgenda:\n- CEO Welcome & Q1 Results\n- Regional Performance Highlights\n- Employee Recognition Awards\n- Open Q&A Session\n\nLight refreshments will be served. Remote employees can join via the Teams link sent to your inbox.',
          location: 'IDH HQ Auditorium, Smart Village, 6th of October',
          startsAt: '2026-06-15T10:00:00.000Z',
          endsAt: '2026-06-15T12:00:00.000Z',
          heroImageUrl:
              'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=800',
          attendeesCount: 342,
          capacity: 500,
          category: 'Meeting',
        ),
        const EventDto(
          id: 2,
          title: 'Mansoura Branch Opening Ceremony',
          description:
              'Be part of the grand opening of our newest state-of-the-art diagnostic center in Mansoura. The ceremony includes a ribbon-cutting with local dignitaries, facility tour, and a celebratory lunch.\n\nTransportation will be arranged from Cairo HQ — sign up by June 1st.\n\nAll IDH employees and their families are welcome to attend this milestone event.',
          location: 'IDH Mansoura Branch, El-Gomhouria St, Mansoura',
          startsAt: '2026-06-20T09:00:00.000Z',
          endsAt: '2026-06-20T14:00:00.000Z',
          heroImageUrl:
              'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?w=800',
          attendeesCount: 128,
          capacity: 200,
          category: 'Celebration',
        ),
        const EventDto(
          id: 3,
          title: 'Annual Health Awareness Day',
          description:
              'IDH\'s flagship community health event featuring free screenings, expert consultations, and wellness workshops for employees and the public.\n\nActivities include:\n- Free blood pressure, cholesterol, and diabetes screenings\n- Nutrition consultation booths\n- Fitness demonstrations\n- Mental health awareness sessions\n- Kids\' health corner\n\nVolunteers needed — sign up earns 50 engagement points!',
          location: 'All IDH Branches Nationwide',
          startsAt: '2026-07-10T08:00:00.000Z',
          endsAt: '2026-07-10T16:00:00.000Z',
          heroImageUrl:
              'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=800',
          attendeesCount: 1247,
          capacity: 5000,
          category: 'Health',
        ),
        const EventDto(
          id: 4,
          title: 'Ramadan Iftar at HQ',
          description:
              'Join your IDH family for our annual Ramadan Iftar gathering at headquarters. A beautiful evening of shared meals, prayers, and community bonding.\n\nMenu curated by Chef Mohamed from Le Méridien. Vegetarian and special dietary options available — please indicate when you RSVP.\n\nPrayer room available on-site. Parking validated for all attendees.',
          location: 'IDH HQ Rooftop Garden, Smart Village, 6th of October',
          startsAt: '2026-03-15T17:30:00.000Z',
          endsAt: '2026-03-15T21:00:00.000Z',
          heroImageUrl:
              'https://images.unsplash.com/photo-1564769625905-50e93615e769?w=800',
          attendeesCount: 215,
          capacity: 250,
          category: 'Celebration',
        ),
        const EventDto(
          id: 5,
          title: 'Lab Safety Training Workshop',
          description:
              'Mandatory hands-on lab safety training covering updated biosafety protocols, spill response procedures, and new PPE requirements.\n\nTopics:\n- Updated specimen handling guidelines\n- Emergency spill response drills\n- New PPE inspection checklist walkthrough\n- Fire safety refresher\n- Incident reporting via SpeakUp\n\nCompletion awards 25 engagement points and is required for all lab personnel by end of month.',
          location: 'IDH Training Center, Heliopolis Branch, 2nd Floor',
          startsAt: '2026-06-05T09:00:00.000Z',
          endsAt: '2026-06-05T13:00:00.000Z',
          heroImageUrl:
              'https://images.unsplash.com/photo-1582719471384-894fbb16e074?w=800',
          attendeesCount: 87,
          capacity: 100,
          category: 'Training',
        ),
        const EventDto(
          id: 6,
          title: 'Year-End Awards Gala',
          description:
              'The most anticipated event of the year! Celebrate our top achievers at the annual IDH Excellence Awards Gala.\n\nCategories:\n- Branch of the Year\n- Innovation Award\n- Customer Excellence\n- Rising Star\n- Lifetime Achievement\n\nDress code: Formal. Partners welcome. Entertainment by a live band and DJ.\n\nPhotography and videography provided — share your moments on social!',
          location: 'Nile Ritz-Carlton, Grand Ballroom, Cairo',
          startsAt: '2026-12-20T19:00:00.000Z',
          endsAt: '2026-12-20T23:59:00.000Z',
          heroImageUrl:
              'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?w=800',
          attendeesCount: 278,
          capacity: 350,
          category: 'Celebration',
        ),
        const EventDto(
          id: 7,
          title: 'Leadership Development Bootcamp',
          description:
              'An intensive 2-day bootcamp for the 2026 Leadership Academy cohort. External coaches from Korn Ferry will lead sessions on strategic thinking, emotional intelligence, and change management.\n\nDay 1: Self-assessment, leadership styles, 360-degree feedback review\nDay 2: Cross-functional team challenge, capstone project briefing, networking dinner\n\nOpen to Leadership Academy participants and nominated managers.',
          location: 'Four Seasons Hotel, Nile Plaza, Cairo',
          startsAt: '2026-07-25T08:30:00.000Z',
          endsAt: '2026-07-26T17:00:00.000Z',
          heroImageUrl:
              'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800',
          attendeesCount: 42,
          capacity: 50,
          category: 'Training',
        ),
        const EventDto(
          id: 8,
          title: 'World Cancer Day Campaign',
          description:
              'IDH joins the global fight against cancer with free screening packages, awareness sessions, and community outreach activities.\n\nFree tests available:\n- PSA screening (men 40+)\n- Mammography referral vouchers (women 35+)\n- Tumor marker panels at reduced rates\n\nAwareness talks by oncology specialists at 10 AM, 12 PM, and 2 PM.\n\nAll employees who participate receive 30 engagement points.',
          location: 'IDH Nasr City Branch & IDH Alexandria-Smouha Branch',
          startsAt: '2026-02-04T08:00:00.000Z',
          endsAt: '2026-02-04T17:00:00.000Z',
          heroImageUrl:
              'https://images.unsplash.com/photo-1579684385127-1ef15d508118?w=800',
          attendeesCount: 534,
          capacity: 2000,
          category: 'Health',
        ),
      ];
}

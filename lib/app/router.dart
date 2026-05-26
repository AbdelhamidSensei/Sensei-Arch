// ═══════════════════════════════════════════════════════════════════
// FILE:     router.dart
// LAYER:    app (navigation configuration)
// PURPOSE:  Defines all routes including the bottom-nav shell, auth
//           guards, hub placeholders, and the users reference feature.
//
// PLAIN ENGLISH:
//   The navigation "map" of the app. After sign-in, the user lands in
//   a StatefulShellRoute with 3 tabs: Home, Dashboard, Profile. Each
//   hub module (Community, Feedback, etc.) has a placeholder route
//   that Phase 4+ replaces with real screens.
//
// WHO CREATES ME:
//   The `routerProvider` — accessed by MaterialApp.router in app.dart.
//
// WHO USES ME:
//   MaterialApp.router uses this for all navigation.
//
// WHAT I TALK TO:
//   Screen widgets, SecureTokenStore (auth check).
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/core/navigation/page_transitions.dart';
import 'package:sensei/features/auth/presentation/sign_in_screen.dart';
import 'package:sensei/features/dashboard/presentation/dashboard_screen.dart';
import 'package:sensei/features/branches/presentation/list/branches_list_screen.dart';
import 'package:sensei/features/community/presentation/community_hub_screen.dart';
import 'package:sensei/features/community/presentation/core_values_screen.dart';
import 'package:sensei/features/community/presentation/management_voice_screen.dart';
import 'package:sensei/features/community/presentation/social_media_screen.dart';
import 'package:sensei/features/events/presentation/detail/event_detail_screen.dart';
import 'package:sensei/features/events/presentation/list/events_list_screen.dart';
import 'package:sensei/features/feedback/presentation/feedback_hub_screen.dart';
import 'package:sensei/features/fun_hub/presentation/culture_quest_screen.dart';
import 'package:sensei/features/fun_hub/presentation/daily_boost_screen.dart';
import 'package:sensei/features/fun_hub/presentation/fun_hub_screen.dart';
import 'package:sensei/features/fun_hub/presentation/mindful_minute_screen.dart';
import 'package:sensei/features/fun_hub/presentation/trivia_screen.dart';
import 'package:sensei/features/newsletters/presentation/detail/newsletter_detail_screen.dart';
import 'package:sensei/features/newsletters/presentation/list/newsletters_list_screen.dart';
import 'package:sensei/features/notifications/presentation/notifications_screen.dart';
import 'package:sensei/features/recognition/presentation/recognition_screen.dart';
import 'package:sensei/features/home/presentation/home_screen.dart';
import 'package:sensei/features/profile/presentation/profile_screen.dart';
import 'package:sensei/features/services/presentation/benefits_screen.dart';
import 'package:sensei/features/services/presentation/it_support_screen.dart';
import 'package:sensei/features/services/presentation/legal_screen.dart';
import 'package:sensei/features/services/presentation/medical_partners_screen.dart';
import 'package:sensei/features/services/presentation/services_hub_screen.dart';
import 'package:sensei/features/splash/presentation/splash_screen.dart';
import 'package:sensei/features/tools/presentation/handbook_screen.dart';
import 'package:sensei/features/tools/presentation/hrbp_screen.dart';
import 'package:sensei/features/tools/presentation/learning_screen.dart';
import 'package:sensei/features/tools/presentation/referrals_screen.dart';
import 'package:sensei/features/tools/presentation/tools_hub_screen.dart';
import 'package:sensei/features/welcome/presentation/welcome_screen.dart';
import 'package:sensei/features/employees/presentation/detail/employee_detail_screen.dart';
import 'package:sensei/features/employees/presentation/list/employees_list_screen.dart';
import 'package:sensei/features/gamification/presentation/badges/badges_screen.dart';
import 'package:sensei/features/gamification/presentation/leaderboard/leaderboard_screen.dart';
import 'package:sensei/features/gamification/presentation/missions/missions_screen.dart';
import 'package:sensei/features/mood/presentation/history/mood_history_screen.dart';
import 'package:sensei/features/personality_test/presentation/personality_test_screen.dart';
import 'package:sensei/features/policies/presentation/detail/policy_detail_screen.dart';
import 'package:sensei/features/policies/presentation/list/policies_list_screen.dart';
import 'package:sensei/features/speakup/presentation/speakup_screen.dart';
import 'package:sensei/features/surveys/presentation/list/surveys_list_screen.dart';
import 'package:sensei/features/surveys/presentation/runner/survey_runner_screen.dart';
import 'package:sensei/features/wellbeing/presentation/wellbeing_screen.dart';


/// Routes that do NOT require authentication.
const _publicPaths = <String>{'/', '/welcome', '/sign-in'};

// Navigator keys for each shell branch.
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _dashboardNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'dashboard');
final _profileNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'profile');

/// Riverpod provider for the app's [GoRouter] instance.
final routerProvider = Provider<GoRouter>((ref) {
  final tokenStore = ref.watch(secureTokenStoreProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',

    // ─── Auth Guard ─────────────────────────────────────────────
    redirect: (BuildContext context, GoRouterState state) async {
      final isPublic = _publicPaths.contains(state.matchedLocation);
      if (isPublic) return null;

      final isAuthenticated = await tokenStore.hasMockAuthToken();
      if (!isAuthenticated) return '/sign-in';
      return null;
    },

    routes: [
      // ─── Splash ──────────────────────────────────────────────
      GoRoute(
        path: '/',
        name: 'splash',
        pageBuilder: (context, state) => PageTransitions.none(
          key: state.pageKey,
          child: const SplashScreen(),
        ),
      ),

      // ─── Welcome ─────────────────────────────────────────────
      GoRoute(
        path: '/welcome',
        name: 'welcome',
        pageBuilder: (context, state) => PageTransitions.fade(
          key: state.pageKey,
          child: const WelcomeScreen(),
        ),
      ),

      // ─── Sign In ─────────────────────────────────────────────
      GoRoute(
        path: '/sign-in',
        name: 'signIn',
        pageBuilder: (context, state) => PageTransitions.slideUpFade(
          key: state.pageKey,
          child: const SignInScreen(),
        ),
      ),

      // ─── Main Shell (bottom navigation) ──────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return Scaffold(
            body: navigationShell,
            bottomNavigationBar: NavigationBar(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: navigationShell.goBranch,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard),
                  label: 'Dashboard',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: 'Profile',
                ),
              ],
            ),
          );
        },
        branches: [
          // Branch 0: Home
          StatefulShellBranch(
            navigatorKey: _homeNavigatorKey,
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                pageBuilder: (context, state) => PageTransitions.fade(
                  key: state.pageKey,
                  child: const HomeScreen(),
                ),
              ),
            ],
          ),

          // Branch 1: Dashboard (default landing after sign-in)
          StatefulShellBranch(
            navigatorKey: _dashboardNavigatorKey,
            routes: [
              GoRoute(
                path: '/dashboard',
                name: 'dashboard',
                pageBuilder: (context, state) => PageTransitions.fade(
                  key: state.pageKey,
                  child: const DashboardScreen(),
                ),
              ),
            ],
          ),

          // Branch 2: Profile
          StatefulShellBranch(
            navigatorKey: _profileNavigatorKey,
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                pageBuilder: (context, state) => PageTransitions.fade(
                  key: state.pageKey,
                  child: const ProfileScreen(),
                ),
              ),
            ],
          ),
        ],
      ),

      // ─── Community hub + sub-features ─────────────────────
      GoRoute(
        path: '/community',
        name: 'communityHub',
        pageBuilder: (context, state) => PageTransitions.slide(
          key: state.pageKey,
          child: const CommunityHubScreen(),
        ),
        routes: [
          GoRoute(
            path: 'newsletters',
            name: 'newslettersList',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const NewslettersListScreen(),
            ),
            routes: [
              GoRoute(
                path: ':id',
                name: 'newsletterDetail',
                pageBuilder: (context, state) {
                  final id = int.parse(state.pathParameters['id']!);
                  return PageTransitions.slideUpFade(
                    key: state.pageKey,
                    child: NewsletterDetailScreen(newsletterId: id),
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: 'events',
            name: 'eventsList',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const EventsListScreen(),
            ),
            routes: [
              GoRoute(
                path: ':id',
                name: 'eventDetail',
                pageBuilder: (context, state) {
                  final id = int.parse(state.pathParameters['id']!);
                  return PageTransitions.slideUpFade(
                    key: state.pageKey,
                    child: EventDetailScreen(eventId: id),
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: 'branches',
            name: 'branchesList',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const BranchesListScreen(),
            ),
          ),
          GoRoute(
            path: 'recognition',
            name: 'recognition',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const RecognitionScreen(),
            ),
          ),
          GoRoute(
            path: 'management-voice',
            name: 'managementVoice',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const ManagementVoiceScreen(),
            ),
          ),
          GoRoute(
            path: 'social-media',
            name: 'socialMedia',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const SocialMediaScreen(),
            ),
          ),
          GoRoute(
            path: 'core-values',
            name: 'coreValues',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const CoreValuesScreen(),
            ),
          ),
        ],
      ),
      // ─── Feedback hub + mood history ─────────────────────────
      GoRoute(
        path: '/feedback',
        name: 'feedbackHub',
        pageBuilder: (context, state) => PageTransitions.slide(
          key: state.pageKey,
          child: const FeedbackHubScreen(),
        ),
        routes: [
          GoRoute(
            path: 'mood-history',
            name: 'moodHistory',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const MoodHistoryScreen(),
            ),
          ),
          GoRoute(
            path: 'surveys',
            name: 'surveysList',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const SurveysListScreen(),
            ),
            routes: [
              GoRoute(
                path: ':id',
                name: 'surveyRunner',
                pageBuilder: (context, state) {
                  final id = int.parse(state.pathParameters['id']!);
                  return PageTransitions.slideUpFade(
                    key: state.pageKey,
                    child: SurveyRunnerScreen(surveyId: id),
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: 'wellbeing',
            name: 'wellbeing',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const WellbeingScreen(),
            ),
          ),
          GoRoute(
            path: 'personality-test',
            name: 'personalityTest',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const PersonalityTestScreen(),
            ),
          ),
          GoRoute(
            path: 'speakup',
            name: 'speakup',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const SpeakupScreen(),
            ),
          ),
        ],
      ),
      // ─── Services hub + sub-features ──────────────────────
      GoRoute(
        path: '/services',
        name: 'servicesHub',
        pageBuilder: (context, state) => PageTransitions.slide(
          key: state.pageKey,
          child: const ServicesHubScreen(),
        ),
        routes: [
          GoRoute(
            path: 'it',
            name: 'itSupport',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const ItSupportScreen(),
            ),
          ),
          GoRoute(
            path: 'legal',
            name: 'legal',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const LegalScreen(),
            ),
          ),
          GoRoute(
            path: 'medical',
            name: 'medicalPartners',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const MedicalPartnersScreen(),
            ),
          ),
          GoRoute(
            path: 'benefits',
            name: 'benefits',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const BenefitsScreen(),
            ),
          ),
        ],
      ),

      // ─── Tools hub + employee directory ────────────────────────
      GoRoute(
        path: '/tools',
        name: 'toolsHub',
        pageBuilder: (context, state) => PageTransitions.slide(
          key: state.pageKey,
          child: const ToolsHubScreen(),
        ),
        routes: [
          GoRoute(
            path: 'directory',
            name: 'employeesList',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const EmployeesListScreen(),
            ),
            routes: [
              GoRoute(
                path: ':id',
                name: 'employeeDetail',
                pageBuilder: (context, state) {
                  final id = int.parse(state.pathParameters['id']!);
                  return PageTransitions.slideUpFade(
                    key: state.pageKey,
                    child: EmployeeDetailScreen(employeeId: id),
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: 'learning',
            name: 'learning',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const LearningScreen(),
            ),
          ),
          GoRoute(
            path: 'handbook',
            name: 'handbook',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const HandbookScreen(),
            ),
          ),
          GoRoute(
            path: 'policies',
            name: 'policiesList',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const PoliciesListScreen(),
            ),
            routes: [
              GoRoute(
                path: ':id',
                name: 'policyDetail',
                pageBuilder: (context, state) {
                  final id = int.parse(state.pathParameters['id']!);
                  return PageTransitions.slideUpFade(
                    key: state.pageKey,
                    child: PolicyDetailScreen(policyId: id),
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: 'referrals',
            name: 'referrals',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const ReferralsScreen(),
            ),
          ),
          GoRoute(
            path: 'hrbp',
            name: 'hrbp',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const HrbpScreen(),
            ),
          ),
        ],
      ),

      // ─── Fun Hub + games ──────────────────────────────────
      GoRoute(
        path: '/fun-hub',
        name: 'funHub',
        pageBuilder: (context, state) => PageTransitions.slide(
          key: state.pageKey,
          child: const FunHubScreen(),
        ),
        routes: [
          GoRoute(
            path: 'culture-quest',
            name: 'cultureQuest',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const CultureQuestScreen(),
            ),
          ),
          GoRoute(
            path: 'trivia',
            name: 'trivia',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const TriviaScreen(),
            ),
          ),
          GoRoute(
            path: 'daily-boost',
            name: 'dailyBoost',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const DailyBoostScreen(),
            ),
          ),
          GoRoute(
            path: 'mindful-minute',
            name: 'mindfulMinute',
            pageBuilder: (context, state) => PageTransitions.slide(
              key: state.pageKey,
              child: const MindfulMinuteScreen(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/missions',
        name: 'missions',
        pageBuilder: (context, state) => PageTransitions.slide(
          key: state.pageKey,
          child: const MissionsScreen(),
        ),
      ),
      GoRoute(
        path: '/leaderboard',
        name: 'leaderboard',
        pageBuilder: (context, state) => PageTransitions.slide(
          key: state.pageKey,
          child: const LeaderboardScreen(),
        ),
      ),
      GoRoute(
        path: '/badges',
        name: 'badges',
        pageBuilder: (context, state) => PageTransitions.slide(
          key: state.pageKey,
          child: const BadgesScreen(),
        ),
      ),
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        pageBuilder: (context, state) => PageTransitions.slide(
          key: state.pageKey,
          child: const NotificationsScreen(),
        ),
      ),

    ],

    // Fallback for unknown routes.
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Route not found: ${state.uri}'),
      ),
    ),
  );
});

// _comingSoonRoute removed — all hubs now have real screens.

// ═══════════════════════════════════════════════════════════════════
// FILE:     router.dart
// LAYER:    app
// PURPOSE:  Configures GoRouter — the app's declarative navigation system.
//
// WHAT IS GoRouter?
//   GoRouter is Flutter's recommended routing package. Instead of
//   Navigator.push() with MaterialPageRoute, you define routes as a
//   list of URL paths ('/browser', '/settings') and GoRouter handles
//   the mapping from URL to widget. Benefits:
//   - URL-based navigation (like web apps — works with deep links)
//   - Declarative route definitions (all routes in one place)
//   - Type-safe navigation with named routes
//   - Easy to add guards, redirects, nested navigation later
//
// WHY A RIVERPOD Provider?
//   Wrapping GoRouter in a Provider<GoRouter> lets other Riverpod
//   consumers (like VistreamApp) access it via ref.watch(). This also
//   means we could later inject route guards that depend on other
//   providers (e.g., redirect to login if not authenticated).
//
// ROUTE STRUCTURE:
//   /          → HomeScreen (platform tiles)
//   /browser   → BrowserScreen (receives URL via `extra`)
//   /settings  → SettingsScreen (privacy toggles)
//
// WHO USES ME: VistreamApp (app.dart) passes this to MaterialApp.router.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:vistream/features/download/presentation/downloads_screen.dart';
import 'package:vistream/features/feed/presentation/feed_screen.dart';
import 'package:vistream/features/home/presentation/home_screen.dart';
import 'package:vistream/features/search/presentation/search_screen.dart';
import 'package:vistream/features/settings/presentation/settings_screen.dart';
import 'package:vistream/features/watch/presentation/watch_screen.dart';

/// App-wide router configuration, provided via Riverpod.
///
/// `Provider<GoRouter>` (not StateProvider) because the router is created once
/// and never changes. Provider is for read-only values; StateProvider is
/// for mutable state.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    /// The first screen the user sees when the app launches.
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/watch/:id',
        name: 'watch',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return WatchScreen(videoId: id);
        },
      ),
      GoRoute(
        path: '/play',
        name: 'play',
        builder: (context, state) {
          // extra is a map: { 'path': String, 'title': String? }
          final extra = state.extra as Map<String, dynamic>?;
          final path = extra?['path'] as String?;
          final title = extra?['title'] as String?;
          if (path == null) {
            return const Scaffold(
              body: Center(child: Text('Missing file path')),
            );
          }
          return WatchScreen(localPath: path, localTitle: title);
        },
      ),
      GoRoute(
        path: '/feed',
        name: 'feed',
        builder: (context, state) => const FeedScreen(),
      ),
      GoRoute(
        path: '/search',
        name: 'search',
        builder: (context, state) => const SearchScreen(),
      ),
      GoRoute(
        path: '/downloads',
        name: 'downloads',
        builder: (context, state) => const DownloadsScreen(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
    /// Shown if someone navigates to an undefined route.
    /// In production, you'd redirect to home instead.
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Route not found: ${state.uri}'),
      ),
    ),
  );
});

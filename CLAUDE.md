# IDH "MY HR APP" — Built on Sensei Architecture

> This document is the **project memory** for Claude Code. Read it at the start of
> every session. It complements (does not replace) the architecture conventions
> already established in this repo. When this document and the existing code
> disagree on architecture, **the existing code wins** — open an issue and we'll
> reconcile.

---

## 1. What We're Building

A Flutter mobile app prototype for **IDH (Integrated Diagnostics Holdings)** — an
internal employee engagement / HR communications app called **"MY HR APP"**.

- **Audience:** ~5,000 IDH employees across Egypt (lab branches, clinics, HQ).
- **Stakeholder review:** HR leadership. They want to see, click, and feel a
  finished product — not technical depth.
- **Final artifact:** an Android APK at `build/app/outputs/flutter-apk/app-release.apk`,
  installable by stakeholders directly.
- **No real backend yet.** Every feature uses mock data following the strategy in §5.
- **Persistence matters.** Mood entries, points, streaks, journal entries, mission
  progress — all must survive an app restart. (Stakeholders will close and reopen
  the app during the demo.)

---

## 2. Architecture Rules (TL;DR — full details in `_READ_THIS_FIRST.md` and the `users` feature)

This project follows **MVVM + Clean Architecture** with three layers per feature:
`presentation → domain → data`. The rules below are absolutes — break them only with explicit permission.

1. **The `users` feature is the reference template.** Every new feature mirrors its
   structure exactly. When in doubt, open `features/users/` and copy the pattern.
2. **Dependency inversion is non-negotiable.** Repositories, APIs, DAOs, storage —
   every cross-layer dependency goes through an abstract interface declared in the
   higher layer.
3. **No layer skipping.** UI → ViewModel → UseCase → Repository → DataSource. Never
   UI → Repository directly. Never ViewModel → API directly.
4. **State is immutable.** Use `Freezed` for DTOs, domain models, and `UiState`s.
   Never mutate — always `copyWith`.
5. **Async results flow through sealed types:** `ApiResult<T>` at the network edge,
   `Resource<T>` everywhere above it. Errors flow as `DomainError` subclasses.
6. **Riverpod is the only DI mechanism.** Every dependency is a provider. Provider
   return types are interfaces, not implementations.
7. **Every ViewModel extends `BaseViewModel<S>`.** Use `emit(newState, reason: ...)`
   to update state — never `state = ...` directly. The base class logs every emission.
8. **Every public API has plain-English doc comments** following the existing banner
   style. Match the tone of the `users` feature exactly — Kotlin/Android analogies
   are welcome and intentional.
9. **Run codegen after touching any `@freezed` / `@DriftDatabase` / `@JsonSerializable` file.**
   `dart run build_runner build --delete-conflicting-outputs`. If you forget, the
   build will fail with cryptic errors. Treat the watch command as standard:
   `dart run build_runner watch --delete-conflicting-outputs`.
10. **`flutter analyze` must pass with zero warnings at the end of every phase.**

---

## 3. What's Different From a Greenfield Project

Three structural changes are required **before** building features. These are tracked
as Phase 0 work and resolve open issues #2, #3, and #4 from the architecture audit.

1. **`AppDatabase` moves from `features/users/data/local/database/` to
   `lib/core/database/`.** Multiple features will share it. Each feature contributes
   its own table file under `features/X/data/local/entity/`, but they all register
   to the single root database.

2. **Drift switches from `NativeDatabase.memory()` to a file-backed database** at
   `path_provider.getApplicationDocumentsDirectory()/sensei.sqlite`. This is what
   gives us persistence for mood, points, streaks, etc. The connection logic lives
   in `lib/core/database/database_connection.dart`.

3. **`router.dart` grows real guards:** the splash route reads auth state from
   `SecureTokenStore` and redirects to either `/sign-in` or `/dashboard`. Protected
   routes (everything except `/splash`, `/welcome`, `/sign-in`) redirect to
   `/sign-in` if `isAuthenticated == false`.

A fourth, smaller enhancement: the `_mapErrorToMessage` helper in `users_list_view_model.dart`
currently does fragile `runtimeType.toString()` matching. Phase 0 replaces it with
a proper sealed `switch` and lifts it to a reusable utility at
`lib/core/domain/domain_error_messages.dart`.

---

## 4. The Existing `users` Feature

**Treat it as a living reference for the duration of the build.** Do not delete it
until Phase 12 (the polish phase). Claude Code should open files from `features/users/`
constantly during feature work to copy patterns.

In Phase 12 we replace it with a real `employees` feature for the IDH directory and
delete the `users` folder.

---

## 5. Mock Data Strategy

**The Golden Rule:** Mock data lives inside the `*_api.dart` class. Nothing above it
in the stack knows or cares that the data is mocked. When real backends arrive,
only the API class bodies change.

### 5.1 Read-Mostly Features (newsletters, events, employees, branches, policies, etc.)

These follow the existing `NetworkBoundResource` pattern verbatim:

```
ViewModel
  → UseCase.call()
    → Repository.getX()           [cache-first + remote refresh]
      → DAO.watchAll()            [Drift — real]
      → _safeApiCall(api.getX())  [the api returns hardcoded DTOs after a 400ms delay]
```

Each `*_api.dart`:

```dart
class NewslettersApi {
  NewslettersApi({required this.dio});  // keep dio injected for the eventual swap
  final Dio dio;

  Future<List<NewsletterDto>> getNewsletters({int page = 1, int limit = 20}) async {
    // Simulate realistic network latency for the demo.
    await Future<void>.delayed(const Duration(milliseconds: 400));
    // TODO(backend): replace with `final r = await dio.get('/newsletters', ...);`
    return MockNewsletters.all.skip((page - 1) * limit).take(limit).toList();
  }
}
```

Hardcoded lists live in `features/<feature>/data/remote/mock/mock_<feature>.dart`.
Keep them in the `data/remote/` folder, not at the root of the feature — they're
faking what the network returns, so they belong next to the API.

### 5.2 Local-Only Features (mood, journal, points, missions, badges, daily boost)

These bypass the network layer entirely. The repository writes to Drift only.

```
ViewModel
  → UseCase.call()
    → Repository.x()
      → DAO.watchX() / DAO.insertX()   [Drift]
```

For these, `Resource<T>` collapses: there's no "network error" possibility, so
the stream emits `ResourceLoading` once on startup, then `ResourceSuccess` for
every Drift change. Errors only fire if Drift itself errors (rare).

### 5.3 Submit-Only Features (speakup, referrals, surveys)

These accept user input and store it locally for the demo. They still return
realistic responses (a fake reference number, e.g. `SPK-A8F3`).

```
ViewModel
  → UseCase.submit(payload)
    → Repository.submit(payload)
      → DAO.insert(payload)
      → returns Resource.success(SubmissionReceipt(reference: 'SPK-A8F3'))
```

### 5.4 Realism Bar

**No "Lorem ipsum". No "John Doe". No `example.com`.** Use realistic IDH-flavored
content everywhere:

- **Names:** Ahmed Hassan, Mariam Adel, Youssef Ibrahim, Nour El-Sayed, Omar Khalil,
  Salma Abdelrahman, Karim Mostafa, Yara Fahmy, Tarek Sobhy, Heba Anwar, etc.
- **Branches:** Maadi, Heliopolis, Nasr City, Alexandria-Smouha, 6th of October,
  New Cairo, Mansoura, Tanta, Zagazig, Ismailia, Sohag, Asyut.
- **Numbers:** look real — "1,247 employees engaged", "87 branches nationwide",
  "EGP 2,500 quarterly bonus".
- **Dates:** mixed past/upcoming, formatted with `intl`. Use "2 hours ago", "Dec 15",
  "in 3 days" — never raw timestamps.
- **Images:** `cached_network_image` with Unsplash for thumbnails (medical / office /
  team / abstract themes) and `https://i.pravatar.cc/300?img=N` (N=1..70) for avatars.

---

## 6. New Packages Required

Add these to `pubspec.yaml` in Phase 1 (after running the audit in Phase 0):

```yaml
# UI
google_fonts: ^6.2.1            # Plus Jakarta Sans
flutter_svg: ^2.0.16            # logo + icon SVGs
cached_network_image: ^3.4.1    # Unsplash + pravatar placeholders
shimmer: ^3.0.0                 # loading skeletons in NetworkBoundResource

# Charts & animations
fl_chart: ^0.69.2               # mood-history line chart
flutter_animate: ^4.5.2         # screen entrance animations
confetti: ^0.8.0                # quiz wins, survey submits
lottie: ^3.3.0                  # welcome screen, empty states

# Utilities
intl: ^0.20.1                   # date formatting
url_launcher: ^6.3.1            # social media directory external links
```

`shared_preferences`, `path_provider`, `flutter_secure_storage`, and `dio` are already
declared — keep them as-is. `path_provider` becomes used in Phase 0 (file-backed Drift).
`shared_preferences` remains unused for now and is fine to leave declared.

---

## 7. Design System (NEW — add to `lib/core/theme/`)

The Sensei project currently uses default Material 3 light/dark themes. We replace
this with a branded IDH design system.

### 7.1 Files to create

```
lib/core/theme/
├── app_colors.dart       # all color tokens
├── app_typography.dart   # Plus Jakarta Sans text theme
├── app_spacing.dart      # 4/8/12/16/20/24/32/40/48 constants
├── app_radii.dart        # 8/12/14/16/999 corner radii constants
├── app_shadows.dart      # named BoxShadow constants
└── app_theme.dart        # builds ThemeData from the tokens above
```

### 7.2 The IDH Palette (from brand)

```dart
// lib/core/theme/app_colors.dart
//
// ╔══════════════════════════════════════════════════════════════════════╗
// ║ FILE      : app_colors.dart                                          ║
// ║ LAYER     : core/theme                                               ║
// ║ PURPOSE   : Centralized color tokens for the entire app.             ║
// ║                                                                      ║
// ║ PLAIN ENGLISH                                                        ║
// ║   This is the ONLY place colors are defined. Widgets reference       ║
// ║   AppColors.xxx — they never hardcode a Color value. To rebrand,     ║
// ║   change values here and the whole app updates.                      ║
// ╚══════════════════════════════════════════════════════════════════════╝

import 'package:flutter/material.dart';

abstract final class AppColors {
  // ── Brand (the 5 official palette colors) ─────────────────────────────
  static const Color brandCrimson = Color(0xFFB11E28);  // primary CTAs, AppBar accents
  static const Color brandWine    = Color(0xFFA50D1A);  // pressed, gradients, dark hero
  static const Color brandRose    = Color(0xFFD97E85);  // soft accent, badges, celebrations
  static const Color brandGray    = Color(0xFFA6A6A6);  // muted text, disabled, icons
  static const Color brandMist    = Color(0xFFF2F2F2);  // page background, dividers

  // ── Base ──────────────────────────────────────────────────────────────
  static const Color white = Color(0xFFFFFFFF);
  static const Color ink   = Color(0xFF1A1A1A);   // near-black for type (no pure black in palette)

  // ── Surfaces ──────────────────────────────────────────────────────────
  static const Color surface     = brandMist;
  static const Color surfaceCard = white;
  static const Color surfaceDark = brandWine;
  static const Color divider     = Color(0xFFE5E5E5);

  // ── Text ──────────────────────────────────────────────────────────────
  static const Color textPrimary   = ink;
  static const Color textSecondary = Color(0xFF595959);
  static const Color textMuted     = brandGray;
  static const Color textOnDark    = white;
  static const Color textOnAccent  = white;

  // ── Derived accents ───────────────────────────────────────────────────
  static const Color accentSoft      = brandRose;
  static const Color accentSoftBg    = Color(0xFFFCE9EB);
  static const Color accentCrimsonBg = Color(0xFFFADCDF);

  // ── Semantic (muted to harmonize) ─────────────────────────────────────
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFD68A1F);
  static const Color danger  = brandCrimson;
  static const Color info    = Color(0xFF3F6FA3);

  // ── Mood spectrum (5 emojis: very happy → very awful) ─────────────────
  static const Color moodGreat = Color(0xFF2E7D32);
  static const Color moodGood  = Color(0xFF8FAF3F);
  static const Color moodMeh   = Color(0xFFD9B23F);
  static const Color moodBad   = Color(0xFFD68A1F);
  static const Color moodAwful = brandCrimson;

  // ── Gamification (badge tiers) ────────────────────────────────────────
  static const Color gold   = Color(0xFFD4A93A);
  static const Color silver = Color(0xFFB8B8B8);
  static const Color bronze = Color(0xFFB07A4A);

  // ── Named gradients ───────────────────────────────────────────────────
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brandWine, brandCrimson],
  );
  static const LinearGradient softGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brandRose, brandCrimson],
  );
}
```

### 7.3 Typography

Plus Jakarta Sans via `google_fonts`. The `TextTheme` defined in `app_typography.dart`
exposes:

| Token | Size | Weight | Use |
|---|---|---|---|
| `displayLarge` | 32 | w800 | Welcome hero |
| `headlineLarge` | 24 | w700 | Screen titles |
| `titleLarge` | 20 | w700 | Section headers |
| `titleMedium` | 16 | w600 | Card titles |
| `bodyLarge` | 16 | w400 | Body copy |
| `bodyMedium` | 14 | w400 | Secondary body |
| `labelLarge` | 14 | w600 | Button text |
| `labelSmall` | 12 | w500 | Captions, chips |

### 7.4 Spacing / Radii / Shadows

```dart
abstract final class AppSpacing {
  static const double xs  = 4;
  static const double sm  = 8;
  static const double md  = 12;
  static const double lg  = 16;
  static const double xl  = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 40;
}

abstract final class AppRadii {
  static const double sm   = 8;
  static const double md   = 12;
  static const double btn  = 14;
  static const double card = 16;
  static const double pill = 999;
}

abstract final class AppShadows {
  static const BoxShadow card = BoxShadow(
    color: Color(0x11000000),
    blurRadius: 20,
    offset: Offset(0, 6),
  );
  static const BoxShadow soft = BoxShadow(
    color: Color(0x0A000000),
    blurRadius: 12,
    offset: Offset(0, 4),
  );
}
```

**Rule:** widgets never hardcode `EdgeInsets.all(16)` — they use `EdgeInsets.all(AppSpacing.lg)`.
Same for radii and shadows. The lint we add in Phase 0 (a custom check) flags violations.

---

## 8. Shared Branded Widgets (NEW — add to `lib/core/widgets/`)

Build these once, reuse in every feature. Each follows the same file-header banner
convention as the rest of the project.

```
lib/core/widgets/
├── idh_scaffold.dart       # screen wrapper: SafeArea, branded back button, optional gradient bg
├── idh_app_bar.dart        # PreferredSizeWidget — white or brand-tinted variants
├── idh_card.dart           # rounded card with soft shadow
├── idh_button.dart         # primary / secondary / ghost / icon variants
├── idh_chip.dart           # pill chip with selected/unselected states
├── idh_text_field.dart     # branded input field
├── module_tile.dart        # the big dashboard tiles (icon + title + arrow)
├── section_header.dart     # "Section Title  >"
├── points_badge.dart       # "+50 pts" pill
├── progress_pill.dart      # horizontal progress bar (used in missions, surveys)
├── mood_selector.dart      # 5-emoji horizontal row
├── shimmer_box.dart        # rectangle skeleton (wraps Shimmer.fromColors)
├── coming_soon_card.dart   # placeholder for not-yet-implemented features
└── empty_state.dart        # used in lists with no data + retry CTA
```

Each widget is a `StatelessWidget` (or `ConsumerWidget` if it reads providers).
All accept a `Key?`. All have `const` constructors where possible.

---

## 9. Feature Backlog

Features are categorized by depth. **Full Clean-Arch** features get the complete
20-file treatment per the recipe in §12 of the architecture report. **Light**
features get only `presentation/` (a screen + small UiState + ViewModel) and pull
their data from inline mock constants. **Hub** features are pure navigation —
just a screen with `ModuleTile`s linking elsewhere.

### 9.1 Full Clean-Arch features (10)

These have real entities, persistence, and represent the architectural showcase.

| Feature | Local-Only? | Description |
|---|---|---|
| `newsletters` | No (cache + mock remote) | Paginated list + detail with hero image |
| `events` | No (cache + mock remote) | Upcoming events list + detail + RSVP |
| `employees` | No (cache + mock remote) | Replaces `users` — directory with search |
| `recognition` | Mixed | Top performers (remote) + shout-outs sent (local) |
| `branches` | No (cache + mock remote) | Top 5 + full list with performance scores |
| `policies` | No (cache + mock remote) | HR policies categorized + content viewer |
| `mood` | Yes | Daily mood log + 30-day history + chart |
| `missions` | Yes | List, complete, earn points/badges |
| `surveys` | Mixed | Survey list (remote) + responses (local) |
| `speakup` | Yes (submissions stored locally) | Anonymous form with reference number |

### 9.2 Light features (presentation only, ~6)

| Feature | Description |
|---|---|
| `wellbeing` | Hero card + 4 topic articles (hardcoded text) |
| `personality_test` | 8-question quiz → archetype result |
| `referrals` | Form with validation, submits to `recognition` infra |
| `learning` | Course cards with progress (state in ViewModel only) |
| `handbook` | Collapsible TOC with hardcoded content |
| `journal` | Text input on home screen (writes to mood feature DB) |

### 9.3 Hub features (navigation only)

| Feature | Description |
|---|---|
| `dashboard` | The 6-tile main grid + featured carousel |
| `community` | Tiles linking to 7 sub-features |
| `feedback` | Tiles linking to mood, surveys, wellbeing, speakup |
| `services` | Tiles + 4 simple info screens (IT, legal, medical, benefits) |
| `tools` | Tiles linking to directory, learning, handbook, policies, referrals, HRBP |
| `fun_hub` | Tiles + 4 game screens (culture quest, trivia, daily boost, mindful minute) |
| `profile` | User profile with stats — reads from mood, missions, points |
| `notifications` | Notification list — reads aggregated state from across features |

### 9.4 Existing features to refresh

| Feature | Current state | Action |
|---|---|---|
| `splash` | Placeholder | Replace with IDH-branded splash + auth check redirect |
| `auth` | Placeholder `SignInScreen` | Implement full mock-login flow with pre-filled creds |
| `home` | Placeholder | Replace with the IDH Home tab (mood + journal + quick stats) |

---

## 10. Routing Plan

Update `lib/app/router.dart` to include:

```
/splash                        (existing — enhance with auth-redirect)
/welcome                       (NEW — first-time welcome screen)
/sign-in                       (existing — implement fully)
/dashboard                     (NEW — shell tab 1, the main hub)
/home                          (NEW — shell tab 0)
/profile                       (NEW — shell tab 2)
/community                     (NEW — hub)
/community/newsletters
/community/newsletters/:id
/community/events
/community/events/:id
/community/recognition
/community/branches
/community/management-voice
/community/social-media
/community/core-values
/feedback                      (NEW — hub)
/feedback/mood-history
/feedback/surveys
/feedback/surveys/:id
/feedback/wellbeing
/feedback/personality-test
/feedback/speakup
/services                      (NEW — hub)
/services/it
/services/legal
/services/medical
/services/benefits
/tools                         (NEW — hub)
/tools/directory
/tools/directory/:id
/tools/learning
/tools/handbook
/tools/policies
/tools/policies/:id
/tools/referrals
/tools/hrbp
/fun-hub                       (NEW — hub)
/fun-hub/culture-quest
/fun-hub/trivia
/fun-hub/daily-boost
/fun-hub/mindful-minute
/missions                      (NEW)
/leaderboard                   (NEW)
/badges                        (NEW)
/notifications                 (NEW)
```

`/home`, `/dashboard`, `/profile` live inside a `StatefulShellRoute.indexedStack`
with a `NavigationBar`. Everything else is a regular `GoRoute` pushed on top.

All routes use the existing `PageTransitions.*` helpers. Choose transitions consciously:
- `slide` for forward navigation within a hub
- `slideUpFade` for opening a detail
- `fade` for tab switches
- `scale` for celebratory screens (mission complete, quiz result)

**Guards:** `redirect:` on the root router redirects unauthenticated users to `/sign-in`
when they try to reach anything other than `/splash`, `/welcome`, `/sign-in`. Auth
state comes from `SecureTokenStore` (existing) — for the prototype, "logged in"
just means a single key `mock_auth_token` exists.

---

## 11. Drift Schema (after migration)

After Phase 0 moves the database to `core/`, the final schema looks like:

**Cached remote tables (read-only from the user's perspective):**
- `newsletters_table`
- `events_table`
- `employees_table`
- `branches_table`
- `recognitions_table`
- `policies_table`
- `vp_messages_table`

**User-data tables (write-heavy):**
- `mood_entries_table` — date, value (1–5), note
- `journal_entries_table` — date, text
- `mission_progress_table` — missionId, currentProgress, completedAt
- `earned_badges_table` — badgeId, earnedAt
- `survey_responses_table` — surveyId, questionId, value
- `shout_outs_sent_table` — toEmployeeId, message, sentAt
- `speakup_submissions_table` — referenceNumber, category, body, submittedAt
- `daily_boost_logs_table` — date, steps, hydration, sleepHours, moodLogged
- `points_table` — singleton row: totalPoints, level, streak, lastActiveDate
- `mindful_streaks_table` — date, completed

Schema version starts at **1** (clean slate — drop and recreate during dev).
After Phase 12 polish, lock it at v1 and document migration rules.

---

## 12. Build & Run Commands

```bash
# Initial pull (after Phase 0 enhancements)
flutter pub get
dart run build_runner build --delete-conflicting-outputs

# Day-to-day development
dart run build_runner watch --delete-conflicting-outputs   # leave running
flutter run                                                # in another terminal

# QA
flutter analyze                                            # must be zero warnings
flutter test                                               # must pass

# Release build (APK for stakeholders)
flutter build apk --release --split-per-abi
# Output: build/app/outputs/flutter-apk/app-arm64-v8a-release.apk (the one to share)
```

**Target APK size:** under 60 MB per ABI. If we cross this, audit unused assets and
oversized Lottie files first.

---

## 13. Coding-Style Rules (additions to the existing conventions)

The existing conventions stand. These additions are specific to the IDH work:

1. **Never hardcode colors, spacing, radii, or shadows.** Always use the design tokens.
2. **Mock-data files live next to their API.** Path:
   `features/X/data/remote/mock/mock_X.dart`. Class name `MockX`. The exported value
   is `static const List<XDto> all = [...];`.
3. **Every screen has an entrance animation** using `flutter_animate`. Default:
   `.fadeIn(duration: 350.ms).slideY(begin: 0.04, end: 0)`. List items stagger by 60ms.
4. **Every dashboard tile must navigate somewhere.** No dead taps. If the destination
   isn't built yet, route to a `ComingSoonCard`-wrapped screen — never to a SnackBar.
5. **Every actionable button gives feedback within 100ms** — either navigation,
   SnackBar, modal, or visible state change.
6. **Image-loading:** always use `cached_network_image` with a `placeholder`
   (`ShimmerBox`) and an `errorWidget` (small gray box with broken-image icon).
7. **No `setState` inside `ConsumerWidget`/`ConsumerStatefulWidget` for app state.**
   App state belongs in providers. Local-only UI state (e.g., a `TabController`)
   can use `setState`.

---

## 14. Definition of Done

The prototype is done when **all** of these are true:

- [ ] Phase 0–12 of `BUILD_PROMPTS.md` are complete
- [ ] `flutter analyze` returns zero warnings, zero info
- [ ] `flutter test` passes (existing tests + new ones for at least the mood feature
      and one full-arch read feature, e.g. `newsletters`)
- [ ] `flutter build apk --release --split-per-abi` produces a working APK
- [ ] Cold-start the app on an emulator (Android API 30+) → splash → welcome →
      sign-in → dashboard renders in under 3 seconds
- [ ] Every route in `router.dart` opens a real screen (no 404s, no `ComingSoonCard`)
- [ ] Logging a mood, then force-stopping and reopening the app, shows the entry persisted
- [ ] Completing a mission awards points; points persist across restarts
- [ ] No "Lorem ipsum", no "John Doe", no `example.com` anywhere — `grep -r` confirms
- [ ] The `users` feature has been replaced by `employees` and its folder is deleted
- [ ] AppDatabase lives in `lib/core/database/` and is file-backed
- [ ] `router.dart` has working auth guards
- [ ] APK is under 60 MB and installs cleanly on a real Android phone

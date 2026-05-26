# IDH HR App — Build Prompts for Claude Code

Open Claude Code in your `sensei` project root. Make sure `CLAUDE.md` is at the
project root so Claude Code reads it automatically. Then paste these prompts **one
at a time, in order.** After each phase:

1. Read what Claude Code did
2. Run `flutter analyze` (it should say "No issues found.")
3. Run `dart run build_runner build --delete-conflicting-outputs` if any `@freezed`
   or Drift table was touched
4. Spot-check the diff
5. Only then move to the next phase

If Claude Code starts losing focus or context, end the session, start a new one,
and say: *"Read CLAUDE.md. We finished Phase N. Continue from Phase N+1."*

---

## Optional preliminary step — rename the project

The package is currently `sensei`. The app's identity is "MY HR APP." You can leave
the package name as-is (only developers see it) or rename. If you want to rename,
do it **before Phase 0** and outside Claude Code — use the
[`rename`](https://pub.dev/packages/rename) package or do it manually. The instructions
below assume the package name stays `sensei` and only the displayed app title changes.

---

## Phase 0 — Audit & Structural Enhancements (≈ 45 min)

> Paste this prompt:

```
Read CLAUDE.md fully, then read _READ_THIS_FIRST.md if it exists, then read
lib/app/app.dart, lib/app/router.dart, lib/main.dart, lib/core/di/core_providers.dart,
and the full features/users/ tree.

We're starting Phase 0: structural enhancements before any feature work. Goal: make
the codebase ready to hold ~10 features cleanly. Do NOT add new features in this phase.

Tasks, in order:

1. Move the Drift database from feature-local to core:
   - Move lib/features/users/data/local/database/app_database.dart → lib/core/database/app_database.dart
   - Move lib/features/users/data/local/database/app_database.g.dart (if it exists) along with it
   - Update its `part` directive accordingly
   - The @DriftDatabase tables list will grow over many features — keep it for now
     as just [UsersTable] but the structure must support adding more

2. Create lib/core/database/database_connection.dart that returns a LazyDatabase
   backed by NativeDatabase on a file at
   `path_provider.getApplicationDocumentsDirectory()/sensei.sqlite`. Inline a doc
   comment explaining this replaces the previous NativeDatabase.memory(). Update
   the `appDatabaseProvider` in lib/core/di/core_providers.dart (or wherever it
   currently lives — find it first) to use this new connection.

3. Move users-table-specific files: lib/features/users/data/local/entity/users_table.dart
   stays where it is (table definitions live with their feature), but the database
   imports it from there. Verify the imports compile after the move.

4. Update lib/features/users/di/users_providers.dart and any other file that
   imported AppDatabase from the old location. Run `flutter analyze` to find all
   broken imports and fix them.

5. Promote the error-message mapping from users_list_view_model.dart (the fragile
   runtimeType.toString() one) into a reusable utility:
   - Create lib/core/domain/domain_error_messages.dart
   - It exports `String messageFor(DomainError error)` using a proper sealed switch
     over NetworkError, ServerError, UnauthorizedError, ValidationError, UnknownError
   - The messages are user-facing strings in English (we'll add Arabic later)
   - Replace the _mapErrorToMessage usage in UsersListViewModel to delegate to this

6. Add real auth guards to lib/app/router.dart:
   - Read SecureTokenStore in a `redirect:` callback on the root router
   - If no `mock_auth_token` key exists and the user is trying to reach anything
     other than /splash, /welcome, /sign-in → redirect to /sign-in
   - If the token exists and the user is on /splash or /welcome or /sign-in → no redirect
     (let the screens handle navigation forward)
   - Add a corresponding helper on SecureTokenStore if needed: hasMockAuthToken(),
     saveMockAuthToken(), clearMockAuthToken()

7. Add the new packages from CLAUDE.md §6 to pubspec.yaml. Run `flutter pub get`.
   If any version is unavailable, use the latest compatible — tell me which.

8. Run `dart run build_runner build --delete-conflicting-outputs`. Fix any
   codegen errors.

9. Run `flutter analyze`. Resolve every warning.

10. Run the app on an emulator if one is available. Confirm the existing users
    feature still works end-to-end (list loads, detail opens). If no emulator, just
    confirm the build compiles.

Report:
- Files moved
- Files modified
- Files created
- Result of flutter analyze
- Any decisions you made independently
```

> **Checkpoint:** AppDatabase now lives in core/, is file-backed, and the users
> feature still works exactly as before. Router has guards. New packages installed.

---

## Phase 1 — Design System & Branded Widgets (≈ 1 h)

> Paste this prompt:

```
Phase 1: Build the IDH design system and shared widgets. CLAUDE.md §7 and §8
have the full spec.

Tasks:

1. Create the theme files exactly as specified in CLAUDE.md §7.1:
   - lib/core/theme/app_colors.dart (use the exact code from CLAUDE.md §7.2)
   - lib/core/theme/app_typography.dart (Plus Jakarta Sans via google_fonts,
     all 8 text styles from CLAUDE.md §7.3)
   - lib/core/theme/app_spacing.dart, app_radii.dart, app_shadows.dart
     (use the exact code from CLAUDE.md §7.4)
   - lib/core/theme/app_theme.dart that exports a single `lightTheme` ThemeData
     wiring all of the above into ColorScheme, TextTheme, AppBarTheme,
     CardTheme, ElevatedButtonTheme, OutlinedButtonTheme, TextButtonTheme,
     InputDecorationTheme, ChipTheme, NavigationBarTheme, SnackBarTheme.
     Skip darkTheme for the prototype — light only.

2. Apply the theme in lib/app/app.dart:
   - Set MaterialApp.router(theme: AppTheme.lightTheme)
   - Remove the default Material 3 themes that are currently there
   - Set the app title to "MY HR APP"

3. Create lib/core/widgets/ with every widget listed in CLAUDE.md §8.
   Each widget file must:
   - Have the full multi-line banner comment in the project's style
     (FILE / LAYER / PURPOSE / PLAIN ENGLISH / WHO CREATES ME / WHO USES ME)
   - Be const-constructable where possible
   - Reference only AppColors / AppSpacing / AppRadii / AppShadows / AppTypography —
     never raw values
   - Have `///` doc comments on every public parameter

   Specifics per widget:

   - idh_scaffold.dart: optional `gradientBackground: bool` flag — when true, uses
     AppColors.brandGradient as the body background.
   - idh_app_bar.dart: two variants via constructors — `.surface()` (white) and
     `.brand()` (brandWine).
   - idh_card.dart: rounded with AppRadii.card, AppShadows.card, AppSpacing.lg padding.
   - idh_button.dart: enum `IdhButtonVariant { primary, secondary, ghost }`.
     Loading state, disabled state, optional leading icon. Primary = brandCrimson
     fill, white text. Secondary = brandCrimson border, brandCrimson text. Ghost =
     transparent, brandCrimson text.
   - idh_chip.dart: selected state uses accentCrimsonBg background + brandCrimson text.
   - idh_text_field.dart: branded outline border, prefix/suffix icon support, error text.
   - module_tile.dart: square-ish tile with icon (top-left), title (bottom-left),
     small arrow icon (bottom-right). Accent color parameter. Used in the dashboard.
   - section_header.dart: "Title" + optional trailing "See all" link.
   - points_badge.dart: pill with "+N pts" — gold variant for big rewards, rose
     for small ones.
   - progress_pill.dart: 8px-tall rounded bar with animated fill.
   - mood_selector.dart: 5 emoji buttons in a row. Selected emoji scales to 1.15x
     and shows a subtle glow. Emits `void Function(int moodValue)` callback.
   - shimmer_box.dart: parameterized width/height/borderRadius wrapping shimmer
     package with our color palette.
   - coming_soon_card.dart: friendly "🚧 Coming soon" with a back button.
   - empty_state.dart: icon + title + subtitle + optional CTA button.

4. Make sure none of the new widgets reference any feature folder — they're all
   feature-agnostic.

5. Run `flutter analyze`. Fix all warnings.

6. (Optional) Build a tiny widget-gallery screen at lib/app/widget_gallery.dart
   that displays one of each widget for visual review. Add a temporary route
   `/widget-gallery` so we can spot-check the design system before applying it
   to features. We'll remove this in Phase 12.

Report:
- File list created
- Any package version issues
- Result of flutter analyze
- Screenshot of /widget-gallery if you ran it
```

> **Checkpoint:** Open `/widget-gallery` and verify the design system looks correct
> — colors match the IDH palette, typography is Plus Jakarta Sans, buttons feel
> tappable, cards have the right shadow weight.

---

## Phase 2 — Splash / Welcome / Sign-In (≈ 1 h)

> Paste this prompt:

```
Phase 2: Replace the three placeholder screens with full IDH implementations.

Tasks:

1. lib/features/splash/presentation/splash_screen.dart:
   - Full-screen brandWine background
   - Centered IDH logo (asset placeholder — create assets/images/idh_logo.png
     placeholder file with a 1x1 transparent PNG if no logo provided yet; we'll
     swap later)
   - Below the logo, a thin animated progress indicator using AppColors.brandRose
   - After 1.5 seconds, check SecureTokenStore.hasMockAuthToken() and navigate:
     - true  → context.go('/dashboard')
     - false → context.go('/welcome')

2. lib/features/welcome/presentation/welcome_screen.dart (NEW feature — create the
   folder following the splash pattern):
   - brandGradient background (brandWine → brandCrimson diagonal)
   - IDH logo at top
   - Centered illustration (use a Lottie animation — search lottiefiles.com for a
     free "welcome wave" animation, download to assets/lottie/welcome.json; if you
     can't find one, build a stylized animated illustration using basic widgets +
     TweenAnimationBuilder)
   - Title: "Welcome to MY HR APP"
   - Subtitle: "Your everyday companion at IDH"
   - IdhButton.primary "Get Started" at the bottom → context.go('/sign-in')
   - Auto-advance to /sign-in after 6 seconds if user doesn't tap

3. lib/features/auth/presentation/sign_in_screen.dart:
   - brandWine gradient header (top 35% of the screen) with IDH logo + "Sign in" title
   - White rounded card bottom (overlapping the header by 20px) containing:
     * IdhTextField for "Username" — pre-filled with "ahmed.hassan@idhholding.com"
     * IdhTextField for "Password" — pre-filled with "••••••••", obscured, visibility toggle
     * "Forgot Password?" text button (small, end-aligned) → SnackBar "Contact IT Helpdesk"
     * IdhButton.primary "Sign In" — full width
     * IdhButton.ghost "Continue as Guest" — full width
   - Below the card: small "v1.0.0 · IDH © 2026"

4. Implement the auth flow following the architecture conventions:
   - lib/features/auth/domain/usecase/mock_sign_in_use_case.dart — takes
     (username, password), waits 1.2s, returns Resource<Unit> via Stream
   - The use case calls SecureTokenStore.saveMockAuthToken() on success
   - lib/features/auth/presentation/sign_in_ui_state.dart — Freezed:
     {isLoading: bool, errorMessage: String?}
   - lib/features/auth/presentation/sign_in_view_model.dart — extends BaseViewModel,
     exposes `signIn(username, password)` and `signInAsGuest()`. On success, the
     ViewModel does not navigate — the screen listens via `ref.listen` and navigates.
   - lib/features/auth/di/auth_providers.dart — provider declarations matching the
     users feature pattern

5. After successful sign-in, navigate with context.go('/dashboard'). Do NOT call
   .pushReplacement or anything that lets the user back-button to the sign-in screen.

6. Implement the logout flow now too (we'll wire it from Profile in Phase 9):
   - Add SecureTokenStore.clearMockAuthToken()
   - Add an unused-for-now use case lib/features/auth/domain/usecase/sign_out_use_case.dart

7. Update lib/app/router.dart:
   - Add /welcome route with welcomeRouteScreen + PageTransitions.fade
   - Make sure /sign-in uses PageTransitions.slideUpFade
   - Confirm the auth guard from Phase 0 redirects correctly

8. Run codegen if you touched any @freezed file:
   `dart run build_runner build --delete-conflicting-outputs`

9. Run flutter analyze. Fix warnings.

10. Run the app. Verify the flow: cold launch → splash → welcome → sign-in → tap
    "Sign In" → loading spinner → dashboard (which is still the empty home for now,
    that's OK — Phase 3 builds it).

Report:
- File tree of changes
- Screenshots of all three screens if running
- Any decisions made
```

> **Checkpoint:** First-launch experience feels professional. Auth state persists
> — close the app after signing in, reopen, you should land on /dashboard.

---

## Phase 3 — Dashboard Shell & Bottom Nav (≈ 1 h)

> Paste this prompt:

```
Phase 3: Build the main shell and the dashboard. This is the first thing
stakeholders see after sign-in, so polish matters.

Tasks:

1. Create three new "shell" features:
   - lib/features/dashboard/presentation/dashboard_screen.dart
   - lib/features/home/presentation/home_screen.dart (replace existing placeholder)
   - lib/features/profile/presentation/profile_screen.dart

   These do NOT need full domain/data layers yet — they're presentation-only for
   now and read from providers we'll create.

2. Update lib/app/router.dart to use StatefulShellRoute.indexedStack:
   - Branch 0: /home → HomeScreen
   - Branch 1: /dashboard → DashboardScreen   (default landing after sign-in)
   - Branch 2: /profile → ProfileScreen
   - The shell builds a Scaffold with a NavigationBar at the bottom. Icons: home
     filled/outlined for Home, dashboard for Dashboard, person for Profile. Use
     AppColors.brandCrimson for the selected tint.
   - Make sure auth-guarded routes redirect here correctly.

3. Dashboard screen (CLAUDE.md §10 → /dashboard):
   - IdhAppBar.surface with IDH logo (small), greeting "Hello, Ahmed 👋", and a
     notification bell IconButton (badge with "3") → context.push('/notifications')
   - Search bar (decorative): IdhTextField with leading search icon, on-tap
     SnackBar "Search coming soon"
   - 2×3 GridView of ModuleTile widgets — six modules:
     1. IDH Comm/unity → /community  (icon: groups, accent: brandCrimson)
     2. Feedback & Interaction → /feedback  (icon: forum, accent: brandRose)
     3. Services & Assistance → /services  (icon: support_agent, accent: info)
     4. Tools & Directories → /tools  (icon: folder_special, accent: warning)
     5. IDH Fun Hub → /fun-hub  (icon: sports_esports, accent: success)
     6. Missions & Rewards → /missions  (icon: emoji_events, accent: gold)
   - "Featured" horizontal carousel (PageView.builder, 4 cards): each card has a
     hero image (Unsplash), title, subtitle. Hardcoded content for now — Phase 4
     wires it to real newsletters.
   - "Top Performers This Week" horizontal scrollable row of avatar+name cards.
     Hardcoded for now — Phase 5 wires it to recognition.

4. Home screen (/home):
   - IdhAppBar.surface with "Good morning, Ahmed" + today's date (intl)
   - "How are you feeling today?" section with a MoodSelector widget. On selection,
     log to a mood provider stub (we'll wire the full feature in Phase 6) and show
     a "+10 pts" toast.
   - "Today's Reflection" IdhCard with a rotating prompt ("Name 5 things you're
     grateful for" / "What made you smile today?" / "5 things you love about your
     job"). The prompt rotates daily (use date-based seed). Includes a multi-line
     TextField with hint "Click here to type whatever comes to your mind" and a
     "Save Entry" button → SnackBar + +15 pts (stub).
   - "Today's Mission" IdhCard with a hardcoded mission for now — wired in Phase 9.
   - Quick stats row: 3 IdhChips — "🔥 7 day streak", "⭐ 240 pts", "🏆 Level 3".

5. Profile screen (/profile):
   - Header: cached_network_image avatar (use pravatar img=12), name
     "Ahmed Hassan", role "HR Coordinator", branch "Maadi Branch"
   - Stats grid: 4 IdhCards — Total Points (1,247), Level (5), Streak (12 days),
     Badges (8/24). Hardcoded — wired in Phase 9.
   - "Progress to Level 6" ProgressPill (0.6 fill).
   - "My Badges" section: horizontal scrollable grid of 8 badge icons →
     context.push('/badges')
   - "Recent Activity" timeline (4 hardcoded items).
   - Settings list (each item is an IdhCard row): Edit Profile, Notifications,
     Language (EN/AR), Theme, Logout. All but Logout show SnackBar. Logout calls
     signOutUseCase + context.go('/welcome').

6. Apply screen entrance animations: every shell screen and pushed screen has
   `.fadeIn(duration: 350.ms).slideY(begin: 0.04, end: 0)` on its main column.
   List items inside stagger by 60ms using flutter_animate.

7. Make sure every tile / button does something:
   - ModuleTiles route to /community, /feedback, etc. — those routes don't have
     real screens yet, so add a temporary route pointing to a ComingSoonCard for each.
     Phases 4+ replace them.
   - "Featured" carousel cards: tap → navigates to /community/newsletters/0
     (placeholder ID, real in Phase 4) or ComingSoonCard for now.
   - Notification bell → ComingSoonCard for now (real in Phase 11).

8. Run flutter analyze. Fix warnings.

Report:
- Screenshots of /home, /dashboard, /profile
- Bottom-nav transitions feel right?
```

> **Checkpoint:** The app already feels real. Stakeholders could be impressed at this
> point if you stopped here — but we're going to add 8 more features.

---

## Phase 4 — Newsletters Feature (the architectural template) (≈ 1 h 15 min)

> Paste this prompt:

```
Phase 4: Build the newsletters feature end-to-end following CLAUDE.md §5.1 and the
recipe in the architecture report §12. This is the most important phase
architecturally — it's the template every other "full clean-arch" feature copies.

Build EVERY file. Do not skip any.

Tasks:

1. Domain layer:
   - lib/features/newsletters/domain/model/newsletter.dart — Freezed model:
     id (int), title, excerpt, body, heroImageUrl, authorName, authorAvatarUrl,
     publishedAt (DateTime), category (String), readTimeMinutes (int), likes (int)

2. Data layer — DTO:
   - lib/features/newsletters/data/remote/dto/newsletter_dto.dart — @freezed +
     @JsonSerializable. Same fields as Newsletter but with DateTime as ISO string.

3. Data layer — Mock:
   - lib/features/newsletters/data/remote/mock/mock_newsletters.dart — class
     MockNewsletters with `static List<NewsletterDto> get all` returning 14
     realistic newsletters. Topics: new branch openings, health-awareness campaigns,
     management announcements, recognition spotlights, training-program invitations,
     ramadan / eid greetings, year-end celebrations. Each body is 4–6 paragraphs.
     Hero images: Unsplash medical/office/lab themes.

4. Data layer — API:
   - lib/features/newsletters/data/remote/api/newsletters_api.dart with method
     `Future<List<NewsletterDto>> getNewsletters({int page = 1, int limit = 20})`.
     Body: `await Future.delayed(400ms); return MockNewsletters.all.skip(...).take(...).toList();`
     Include a TODO comment for the real Dio swap.
   - Inject Dio in the constructor even though unused, to match the production shape.

5. Data layer — Drift:
   - lib/features/newsletters/data/local/entity/newsletters_table.dart — Drift Table.
     Add the table to AppDatabase (`tables: [UsersTable, NewslettersTable]`).
     The body and heroImageUrl can be TextColumn().withDefault('').
   - lib/features/newsletters/data/local/dao/newsletters_dao.dart — methods:
     watchAll() → Stream, getById(int), upsertAll(List), clear().

6. Data layer — Mappers:
   - lib/features/newsletters/data/mapper/newsletter_dto_mapper.dart — extension
     NewsletterDtoMapper on NewsletterDto with toDomain() and toEntity()
   - lib/features/newsletters/data/mapper/newsletter_entity_mapper.dart — extension
     NewsletterEntityMapper on NewsletterEntity with toDomain(); extension on
     List<NewsletterEntity> with toDomain() that returns List<Newsletter>

7. Domain layer — Repository:
   - lib/features/newsletters/domain/repository/newsletters_repository.dart — abstract:
     Stream<Resource<List<Newsletter>>> getNewsletters({int page = 1, int limit = 20})
     Stream<Resource<Newsletter>> getNewsletterById(int id)

8. Data layer — Repository impl:
   - lib/features/newsletters/data/repository/newsletters_repository_impl.dart —
     implements NewsletterRepository using NetworkBoundResource pattern identical
     to UsersRepositoryImpl. Copy that file structure verbatim, then adapt.

9. Domain layer — Use cases:
   - lib/features/newsletters/domain/usecase/get_newsletters_use_case.dart
   - lib/features/newsletters/domain/usecase/get_newsletter_by_id_use_case.dart

10. DI:
    - lib/features/newsletters/di/newsletters_providers.dart — mirror users_providers.dart:
      newslettersApiProvider, newslettersDaoProvider, newslettersRepositoryProvider,
      getNewslettersUseCaseProvider, getNewsletterByIdUseCaseProvider,
      newslettersListViewModelProvider, newsletterDetailViewModelProvider.family

11. Presentation — list:
    - lib/features/newsletters/presentation/list/newsletters_list_ui_state.dart —
      Freezed: {isLoading, items: List<Newsletter>, errorMessage, isRefreshing}
    - lib/features/newsletters/presentation/list/newsletters_list_view_model.dart —
      extends BaseViewModel, subscribes to GetNewslettersUseCase stream, exposes
      refresh() that re-subscribes
    - lib/features/newsletters/presentation/list/widgets/newsletter_list_item.dart
    - lib/features/newsletters/presentation/list/widgets/newsletter_list_shimmer.dart
      — uses ShimmerBox for the loading state
    - lib/features/newsletters/presentation/list/newsletters_list_screen.dart —
      IdhScaffold + IdhAppBar.surface + RefreshIndicator + body switches on uiState:
      loading → shimmer list; error → EmptyState with retry; success → ListView.

12. Presentation — detail:
    - lib/features/newsletters/presentation/detail/newsletter_detail_ui_state.dart
    - lib/features/newsletters/presentation/detail/newsletter_detail_view_model.dart
    - lib/features/newsletters/presentation/detail/newsletter_detail_screen.dart:
      SliverAppBar with hero image, then title, author row, category chip, body
      paragraphs. Bottom action bar (Like, Comment, Share, Save) — all SnackBars.
      Use Hero animation on the image, with tag `newsletter-image-{id}`.
      The matching tag is on the list item's thumbnail.

13. Router: add the two newsletter routes to /community/newsletters and
    /community/newsletters/:id with slide / slideUpFade transitions.

14. Wire the dashboard "Featured" carousel: it now reads top 4 newsletters from
    `newslettersRepositoryProvider`. Each tile → context.push('/community/newsletters/$id').

15. Run codegen: `dart run build_runner build --delete-conflicting-outputs`
16. Run flutter analyze. Fix warnings.
17. Add a unit test:
    test/features/newsletters/presentation/list/newsletters_list_view_model_test.dart
    using mocktail, copying the pattern from
    test/features/users/presentation/list/users_list_view_model_test.dart.

18. Demo the flow: dashboard → tap newsletters tile → list loads with shimmer
    → tap an item → detail opens with hero animation → back → still there.

Report:
- Full file tree of files created
- Codegen output
- flutter analyze output
- Test result
```

> **Checkpoint:** This is the moment of truth — if newsletters works end-to-end,
> every other feature is a copy-paste. Time spent debugging here saves hours later.

---

## Phase 5 — Events + Branches + Recognition (≈ 1 h 30 min)

> Paste this prompt:

```
Phase 5: Build three more cache+remote features following the newsletters template.

For each feature, mirror the EXACT 20-file structure of newsletters/. Use
mocktail tests only for the events ViewModel (not all three — too slow). Skip
the Hero animation for these.

FEATURE 1: events
- Newsletter → Event. Fields: id, title, description, location (string with branch
  name + address), startsAt, endsAt, heroImageUrl, attendeesCount, capacity,
  category (e.g., "Training", "Celebration", "Health"), isRsvpd (bool, defaults false)
- Mock: 8 events. Include: Q1 Town Hall, Mansoura Branch Opening Ceremony, Annual
  Health Awareness Day, Ramadan Iftar at HQ, Lab Safety Training Workshop, Year-End
  Awards Gala, Leadership Development Bootcamp, World Cancer Day Campaign
- Routes: /community/events and /community/events/:id
- Detail screen has an "RSVP" IdhButton that toggles isRsvpd in local DAO (no remote);
  on RSVP, the use case writes to the entity directly, the Drift watch updates UI.
- Add to dashboard: a "Upcoming Events" small horizontal carousel in the home screen.

FEATURE 2: branches
- Branch model: id, name, region, manager (string), employeeCount, performanceScore
  (0-100), trendDirection (up/down/flat), heroImageUrl
- Mock: 20 branches across Egypt — see CLAUDE.md §5.4 for the names
- The list screen has a sticky "Top 5 Performers This Week" section at the top
  using brand gradient cards, then the full list below sorted by score.
- Routes: /community/branches
- No detail screen for now — branches just shows the list.

FEATURE 3: recognition
- Two related models:
  - TopPerformer: id, employeeName, role, branch, photoUrl, monthlyPoints, achievement
  - ShoutOut: id (local autoincrement), fromName ("Ahmed Hassan"), toEmployeeId,
    toName, message, sentAt (local time)
- TopPerformer comes from the mock remote (5 entries). ShoutOuts are local-only
  (Drift writes). The repository has both `getTopPerformers()` and
  `sendShoutOut(toEmployeeId, message)`.
- List screen at /community/recognition:
  - Big "Employee of the Month" hero IdhCard at top: brandGradient bg, white text,
    avatar, name, branch, multi-sentence reason
  - "Top Performers This Week" grid (4 cards with crown icons on top 3)
  - "Recent Shout-outs" list (reads from local DAO)
- Floating action button "Send a Shout-out" → opens a modal bottom sheet:
  - Employee picker (Autocomplete reading from employeesRepositoryProvider — but
    employees feature ships in Phase 6, so for this phase, hardcode a List<String>
    of 10 names. We refactor in Phase 6.)
  - Multi-line message TextField
  - "Send" IdhButton.primary → calls sendShoutOut → success Snackbar + +25 pts +
    closes modal + the new shout-out appears in the local list
- Wire the dashboard's "Top Performers This Week" row to the real repository.

After all three features:
17. Run codegen and flutter analyze.
18. Smoke-test each: open list, open detail (if applicable), trigger the local-write
    action (RSVP / shout-out), confirm the change persists across a hot restart.

Report files created per feature.
```

> **Checkpoint:** Community module is mostly real now. Stakeholders can click into
> newsletters, events, recognition, branches and see polished content.

---

## Phase 6 — Employees Feature (replaces `users`) (≈ 45 min)

> Paste this prompt:

```
Phase 6: Build the employees feature that replaces the users feature.

Approach: COPY users to employees first (preserving the working pattern), then
adapt the model and content, then delete users at the very end of this phase.

Tasks:

1. Recursively copy lib/features/users/ → lib/features/employees/.
2. In every file under features/employees/:
   - Replace `users` → `employees` (case-sensitive)
   - Replace `Users` → `Employees`
   - Replace `User` → `Employee` (as a Dart type)
   - Replace `user` → `employee` (as a variable/parameter name)
   - Rename files: user_*.dart → employee_*.dart, users_*.dart → employees_*.dart

3. Expand the Employee model with IDH-relevant fields:
   - id, name, role, branch, avatarUrl, email, phone, joinedDate, bio,
     isHrbp (bool), department (string), reportsToId (int?)

4. Update the API to return realistic data: replace the JSONPlaceholder Dio call
   with a mock list of 30 employees following the mock-data pattern from §5.1.
   Mix of roles: Lab Technician, Receptionist, Branch Manager, Senior Doctor,
   HR Coordinator, IT Support, etc. Spread across the 20 branches.

5. Update the Drift entity table accordingly (add new columns). Bump schema version
   to 2 OR just drop and recreate during dev — your call, but document the choice.

6. Update screens:
   - employees_list_screen.dart: add a search IdhTextField at the top that filters
     the list in-memory. Each list tile shows avatar, name, role, branch.
   - employee_detail_screen.dart: SliverAppBar with branded gradient, then a full
     profile section: large avatar, name, role, branch, joined date, bio paragraph.
     Action row: Call (url_launcher → tel:), Email (mailto:), Teams (SnackBar).
     "Reports To" / "Direct Reports" sections that look up other employees by id.

7. Wire routes:
   - /tools/directory → EmployeesListScreen
   - /tools/directory/:id → EmployeeDetailScreen

8. Refactor Phase 5's recognition shout-out modal to use the real employees
   repository for the Autocomplete picker (instead of the hardcoded list).

9. Update the tools hub (which doesn't exist yet — create it in Phase 11) and the
   profile screen — they reference employees in different ways.

10. Remove the /users and /users/:id routes from lib/app/router.dart (they're
    superseded by /tools/directory).

11. Run codegen. Run `flutter analyze`. Run existing tests (most should still
    pass after the rename — fix any breakage).

12. ONLY AFTER everything compiles and analyzes clean:
    - Delete lib/features/users/ entirely.
    - Delete test/features/users/ entirely (replace with the equivalent
      employees test).
    - Update any straggling imports.

13. Run flutter analyze one more time. Should be zero issues.

Report: files renamed/created/deleted, test results.
```

> **Checkpoint:** The reference `users` feature is gone, replaced by a real IDH
> directory. The codebase no longer has demo placeholders.

---

## Phase 7 — Mood Tracking + Journal (local-only feature) (≈ 1 h)

> Paste this prompt:

```
Phase 7: Build the mood feature using the local-only pattern from CLAUDE.md §5.2.
This demonstrates that the architecture handles write-heavy features too.

Tasks:

1. Domain models (lib/features/mood/domain/model/):
   - mood_entry.dart — Freezed: id, date (DateTime, date-only), value (int 1–5),
     note (String?), createdAt
   - journal_entry.dart — Freezed: id, date, text, prompt (the question shown), createdAt

2. Drift tables (lib/features/mood/data/local/entity/):
   - mood_entries_table.dart — id autoincrement, date (uniqueness constraint on date —
     one mood per day; replacement on conflict), value, note, createdAt
   - journal_entries_table.dart — id, date, text, prompt, createdAt
   - Register both with AppDatabase.

3. DAO (lib/features/mood/data/local/dao/mood_dao.dart):
   - watchAllMoodEntries() → Stream<List<MoodEntryEntity>>
   - upsertMoodEntry(MoodEntryEntity) — replace by date
   - watchLast30Days() → Stream filtered
   - getAverageMood() → Future<double>
   - insertJournalEntry(JournalEntryEntity)
   - watchAllJournalEntries()

4. Mappers (lib/features/mood/data/mapper/):
   - mood_entry_entity_mapper.dart
   - journal_entry_entity_mapper.dart

5. Repository (lib/features/mood/):
   - domain/repository/mood_repository.dart (abstract) with:
     Stream<Resource<List<MoodEntry>>> watchAllMoodEntries()
     Stream<Resource<List<MoodEntry>>> watchLast30Days()
     Future<void> logMood({required int value, String? note})
     Stream<Resource<List<JournalEntry>>> watchAllJournalEntries()
     Future<void> addJournalEntry({required String text, required String prompt})
   - data/repository/mood_repository_impl.dart: no remote, just Drift. Streams emit
     Resource.loading() then start mapping the DAO stream to Resource.success().

6. Use cases (lib/features/mood/domain/usecase/):
   - log_mood_use_case.dart
   - watch_mood_history_use_case.dart
   - watch_average_mood_use_case.dart
   - add_journal_entry_use_case.dart

7. DI: lib/features/mood/di/mood_providers.dart

8. Seed data: on first launch only (use shared_preferences flag), seed 30 days of
   mock mood data so the history chart looks real out of the box. Implement in
   MoodRepositoryImpl init or in a `seedMoodHistory()` use case called from
   AppStartup. (Decide which — match how splash currently bootstraps.)

9. Wire the home screen's MoodSelector:
   - On tap → moodViewModel.logMood(value) → +10 pts toast
   - Reads "today's mood" from the watch stream and highlights it if set
   - "Save Entry" on the journal text field calls addJournalEntry → +15 pts

10. Build the mood history screen at lib/features/mood/presentation/history/:
    - history_ui_state.dart
    - history_view_model.dart (subscribes to watchLast30DaysUseCase)
    - history_screen.dart:
      * IdhAppBar.surface "Mood Tracker"
      * Summary card: average mood (with emoji), best day, worst day
      * fl_chart LineChart of 30 days. Line color brandCrimson, dots colored by
        mood scale (use AppColors.moodGreat/Good/Meh/Bad/Awful). Smooth curve.
        Touch tooltip shows date + label.
      * "Insights" card with a mock insight (rotates based on data: "Your mood
        tends to dip on Mondays" / "Best month yet!" / etc.)
      * Recent entries list (last 10) with date, emoji, note

11. Route: /feedback/mood-history → HistoryScreen

12. Run codegen, run flutter analyze, smoke test.

13. ACID test: log a mood, force-stop the app, reopen — mood persists. Add an
    entry to the journal, force-stop, reopen — journal entry persists. If these
    don't work, the Drift file-backed setup from Phase 0 is broken.

Report file tree + ACID test result.
```

> **Checkpoint:** Mood and journal entries persist across app restarts. The chart
> renders with seeded data. This proves the file-backed Drift works.

---

## Phase 8 — Missions + Points + Badges + Leaderboard (≈ 1 h 15 min)

> Paste this prompt:

```
Phase 8: Build the full gamification system. This is the differentiator feature —
make it shine.

Tasks:

1. Domain models (lib/features/gamification/domain/model/):
   - mission.dart — id, title, description, category (daily/weekly/all-time),
     targetProgress, rewardPoints, iconName, isCompletedToday (computed)
   - badge_model.dart — id, name, description, iconName, tier (bronze/silver/gold),
     unlockRule (text — "Log mood 7 days in a row")
   - points_state.dart — totalPoints, level, levelProgress (0..1), streakDays,
     badgesEarnedCount

2. Drift tables (lib/features/gamification/data/local/entity/):
   - mission_progress_table.dart — missionId, currentProgress, completedAt
   - earned_badges_table.dart — badgeId, earnedAt
   - points_table.dart — singleton (id always 1): totalPoints, lastActiveDate

3. Mock data (catalogue of missions and badges — not user data):
   - lib/features/gamification/data/remote/mock/mock_missions.dart — 15 missions
   - lib/features/gamification/data/remote/mock/mock_badges.dart — 24 badges

4. DAO + Repository + UseCases following the patterns:
   - watch missions (combines static catalogue + dynamic progress from DAO)
   - watch badges
   - watchPoints (singleton stream)
   - completeMission(missionId) → updates progress, awards points, possibly unlocks badges
   - addPoints(int amount, {required String reason}) → updates points + checks for
     level-up + checks badge unlock conditions
   - checkAndUnlockBadges() — runs after every points change

5. The points provider becomes the SINGLE SOURCE OF TRUTH for points across the app.
   Replace every "+N pts" SnackBar trigger with a real call to
   `pointsViewModel.addPoints(n, reason: 'mood logged')`.

6. Update the home screen, profile screen, and dashboard featured row to read
   from the real gamification repository:
   - Home quick stats — wire to real streak, points, level
   - Profile stats grid — wire all 4 stats
   - Profile "Progress to next level" — wire to levelProgress
   - Profile "My Badges" — wire to earned badges

7. Build the new screens:

   a) /missions — MissionsScreen with TabBar (Daily / Weekly / All-Time).
      Each tab shows a list of mission cards: icon, title, description,
      ProgressPill (currentProgress / targetProgress), reward badge.
      Tapping a mission opens a modal with the full description and a
      "Mark Complete" button (for demo purposes — normally missions complete
      automatically). On completion: confetti + +N pts toast + UI updates.

   b) /badges — BadgesScreen with a grid of 24 badges. Earned ones full-color
      with a soft glow. Unearned ones grayscale with a lock icon overlay.
      Tap → modal showing badge name, description, "How to earn".

   c) /leaderboard — LeaderboardScreen. Top 3 podium UI at top
      (gold/silver/bronze tiers with crown icons). Below: ranked list 4..10.
      Sticky "Your rank: #14 · Keep going!" footer card. Use the employees
      feature for names and avatars; assign mock monthly points to each.

8. Routes: /missions, /badges, /leaderboard. Add the missing /badges route from
   profile.

9. Wire EVERYTHING that previously showed a fake +N toast:
   - Mood log → +10 pts, "mood_logged" reason
   - Journal save → +15 pts, "journal_added"
   - Newsletter read (open detail) → +5 pts, "newsletter_read"
   - Event RSVP → +10 pts, "event_rsvp"
   - Shout-out sent → +25 pts, "shout_out_sent"
   - Mission complete → variable, "mission_complete"
   - Survey submitted → +50 pts (Phase 9), "survey_submitted"

10. Streak logic: track lastActiveDate in points_table. On any +pts event, if
    lastActiveDate is yesterday → streakDays++. If lastActiveDate is today →
    no change. If older than yesterday → streakDays = 1. Update lastActiveDate.

11. Run codegen. Run flutter analyze. Smoke-test the full loop:
    log mood → +10 pts → see total update on home → open profile → stats correct
    → check missions tab — "Log Mood 7 Days" mission updates → eventually unlocks
    "Mindful Beginner" badge.

Report file tree, plus a screenshot of completed-mission confetti.
```

> **Checkpoint:** The gamification loop closes. Every action awards real points
> that persist. This is the feature stakeholders will play with longest.

---

## Phase 9 — Surveys + Speakup + Wellbeing (≈ 1 h)

> Paste this prompt:

```
Phase 9: Build the remaining feedback-module features.

FEATURE 1: surveys
- Full clean-arch following the newsletters template.
- Domain: Survey (id, title, description, questions, estimatedMinutes, deadline,
  isCompleted). Question (id, prompt, type [rating | multipleChoice | text],
  options, required).
- Mock 4 surveys: Q4 Engagement, Office Environment, Management 360, Wellbeing Pulse.
  5 questions each, mixed types.
- SurveyResponse table (local) — surveyId, questionId, value (json string).
- Repository combines remote survey list + local response state to compute
  isCompleted.
- Screens:
  * /feedback/surveys — list with completion %, deadline, estimated minutes
  * /feedback/surveys/:id — multi-step survey runner with progress bar
    - Rating: 5 stars
    - Multiple choice: radio list with the options
    - Text: multi-line IdhTextField
    - "Next" / "Previous" / "Submit" buttons; "Submit" → confetti + +50 pts +
      writes responses to local DAO + back to list (now shows completed state)

FEATURE 2: speakup
- Local-only feature. Drift table speakup_submissions_table (reference, category,
  body, submittedAt).
- Route: /feedback/speakup
- Screen with:
  * Reassuring header IdhCard: "Your voice matters. Submissions are anonymous."
  * Category Dropdown: Harassment, Safety, Ethics, Operations, Other
  * Multi-line IdhTextField (min 4 lines, max 12)
  * Optional "attach file" decorative button (SnackBar "File attachment coming soon")
  * "Submit Anonymously" IdhButton.primary
- On submit: generate reference SPK-{4-hex} (e.g., SPK-A8F3), write to DAO, show
  success screen ("Thank you. Your reference number is SPK-A8F3. Keep it for follow-up.").

FEATURE 3: wellbeing
- Presentation-only (CLAUDE.md §9.2). No data layer.
- Route: /feedback/wellbeing
- Screen: hero card with calming gradient ("Take care of yourself"), then 4
  IdhCards: Mental Health, Physical Wellness, Nutrition, Sleep. Each tap opens a
  content screen with a 3-paragraph hardcoded article and a "Mark as Read" button
  (+10 pts).

FEATURE 4 (small): personality_test
- Presentation-only.
- Route: /feedback/personality-test
- Intro card → 8-question flow → result archetype (Connector / Builder /
  Visionary / Guardian) based on tally. Result card shareable look.

Run codegen, analyze, test:
- Submit a survey → see it as "completed" on the list
- Submit speakup → reference number generated → log out → log back in → submission
  still in local DB (visible from a debug Drift query in logs)
```

> **Checkpoint:** Feedback hub is done. Mood, surveys, speakup, wellbeing, personality
> test all reachable and functional.

---

## Phase 10 — Fun Hub Games (≈ 1 h)

> Paste this prompt:

```
Phase 10: Build the four Fun Hub games. These are presentation-heavy and animation-heavy.

First, build a reusable component:

  lib/core/widgets/quiz_runner.dart — a self-contained quiz widget
    that takes:
      - List<QuizQuestion> questions
      - String title
      - int rewardPoints
      - void Function() onComplete
    It manages internal state for current question, selected answer, timer (15s
    per question, optional via `withTimer: bool`), and shows:
      - Progress bar at top
      - Question prompt
      - Multiple-choice options as tappable cards
      - "Submit" button (or auto-advance on tap if you prefer)
      - End screen: score, points awarded, confetti, "Done" button
    Used by Culture Quest, Trivia, and the Core Values quiz from Phase 11.

Then build the four games:

FEATURE 1: culture_quest (/fun-hub/culture-quest)
- 10 questions about IDH (mock content):
  - "What year was IDH founded?" — 1979 / 1995 / 2004 / 2013
  - "How many branches does IDH operate?" — 60 / 87 / 120 / 200
  - "What is IDH's core value related to patient care?" — etc.
- Use QuizRunner.

FEATURE 2: trivia (/fun-hub/trivia)
- 10 mixed general-knowledge + medical-themed questions.
- Use QuizRunner with timer=true (15s/question, gets harder).

FEATURE 3: daily_boost (/fun-hub/daily-boost)
- Track 4 daily habits — schema in daily_boost_logs_table:
  date, steps, hydrationCups, sleepHours, moodLogged.
- Screen:
  * Header card "Today's Daily Boost"
  * Steps: large circular progress (target 8,000), tap +/- 500 buttons
  * Hydration: row of 8 water-glass icons; tap to fill
  * Sleep: horizontal slider 0–12 hours
  * Mood: chip that says "✅ Logged today" or "Tap to log" → routes to home if not logged
  * "Log Today" IdhButton.primary at bottom → +20 pts + writes to DAO
- The state of these 4 controls is in a local Drift row keyed by today's date —
  reloading the screen reflects yesterday's reset.

FEATURE 4: mindful_minute (/fun-hub/mindful-minute)
- Animated breathing circle (4-7-8 pattern):
  - Inhale 4s (circle expands)
  - Hold 7s (circle holds, subtle glow pulse)
  - Exhale 8s (circle contracts)
  - Loops 3 cycles (~57s)
- Background subtly shifts between brandRose and a soft mist color during phases.
- Countdown timer in the top-right.
- After 60s: completion screen "Well done. Streak: N days." + +15 pts.
- Writes a row to mindful_streaks_table (date, completed).

Run codegen, analyze, smoke-test all four.
```

> **Checkpoint:** All games functional. Take a quiz end-to-end; do a mindful minute;
> log a daily boost.

---

## Phase 11 — Hub Screens + Light Features (≈ 1 h)

> Paste this prompt:

```
Phase 11: Fill in the remaining hub screens and light features that are mostly
navigation + hardcoded content. No new data layers — these are presentation-only.

Hubs to build:

1. /community — CommunityHubScreen: tiles linking to newsletters, events, recognition,
   branches, management-voice, social-media, core-values
2. /feedback — FeedbackHubScreen: tiles linking to surveys, mood-history, wellbeing,
   personality-test, speakup
3. /services — ServicesHubScreen: tiles linking to /services/it, /services/legal,
   /services/medical, /services/benefits
4. /tools — ToolsHubScreen: tiles linking to /tools/directory, /tools/learning,
   /tools/handbook, /tools/policies, /tools/referrals, /tools/hrbp
5. /fun-hub — FunHubScreen: tiles linking to the four games + "View Leaderboard" CTA

Hub screen template: IdhScaffold + IdhAppBar.surface with title + a hero IdhCard
that briefly describes the section + a vertical list of bigger ModuleTiles.

Light feature screens:

6. /community/management-voice — list of 5 VP cards (photo, name, title — CEO, COO,
   CHRO, etc., message preview). Tap → expanded view with full quote + "Play Video"
   button (SnackBar "Video coming soon"). Hardcoded list.

7. /community/social-media — grid of 6 platform IdhCards: Facebook, Instagram,
   LinkedIn, X, YouTube, TikTok. Each tap → url_launcher to https://facebook.com/idhholding
   (or equivalent — use realistic IDH-flavored URLs even if they 404).

8. /community/core-values — list of 5 IDH values (We Care, Integrity, Excellence,
   Teamwork, Innovation). Each value: icon + name + 2-paragraph description.
   "Take the Values Quiz" IdhButton at bottom → uses QuizRunner with 5 questions
   about the values → +30 pts on completion.

9. /services/it — Intro card + "Open IT Ticket" IdhButton.primary (SnackBar
   "Opening Freshworks…") + 8-item FAQ as ExpansionTiles.

10. /services/legal — Big "Emergency Hotlines" hero card with 3 phone numbers
    tappable via url_launcher tel: + Legal advice info cards.

11. /services/medical — Searchable list of 15 mock partner clinics/hospitals with
    address, phone, specialties chips. Tap a phone → tel:.

12. /services/benefits — Hero IdhCard + "Download PDF" button (SnackBar) + benefits
    grouped list: Health Insurance, Dental, Vision, Meal Allowance, Transport,
    Education Assistance, Gym Membership, Performance Bonus, etc. Each is an
    IdhCard with icon + name + description.

13. /tools/learning — Course cards with thumbnails (Unsplash), progress bars,
    "Enroll" / "Continue" buttons. State in ViewModel only (no Drift). 10 courses.

14. /tools/handbook — Table of contents with 8 ExpansionTile sections (Welcome,
    Culture, Code of Conduct, Benefits, Leave Policy, IT Security, Health & Safety,
    Contact Directory). Each expands to 2-3 paragraphs of hardcoded content.

15. /tools/policies — Full clean-arch follows newsletters template (this is the
    10th and final full-arch feature). Schema: policy (id, title, category, content,
    lastUpdated). 12 mock policies. List grouped by category. Detail screen shows
    full content in styled scrollable view.

16. /tools/referrals — Form-only screen with validation:
    Candidate Name (required), Email (required, email format), Phone, Position,
    LinkedIn URL (url format), Why-recommend (multi-line, required, min 20 chars).
    Submit → confetti + +100 pts + form reset.

17. /tools/hrbp — List of 5 HRBP IdhCards: photo, name, branch, phone, email,
    "Available Now" green dot indicator (randomly true/false). Tap → action sheet.

18. /notifications — NotificationsScreen: aggregated list pulled from across
    features. 15 items mixing newsletter publishes, mission completions, recognition
    received, survey reminders, mood reminders, badge unlocks. Read/unread state
    (local), pull-to-refresh, tap → relevant route.

19. Wire the notification bell on the dashboard to show the unread count.

Run codegen + flutter analyze. Most screens won't trigger codegen — only #15 will.
```

> **Checkpoint:** Every route in the router opens a real screen. No more ComingSoonCard
> anywhere except in dev artifacts.

---

## Phase 12 — Polish & APK Build (≈ 1 h)

> Paste this prompt:

```
Phase 12: Final polish + production APK.

Tasks:

1. Delete the temporary /widget-gallery route and its file. Search for any
   remaining ComingSoonCard usage; if any, replace with the real screen.

2. App icon: install flutter_launcher_icons. Configure it in pubspec.yaml to use
   assets/images/idh_logo.png (background brandWine) and run its generation.

3. Splash: install flutter_native_splash. Configure with background brandWine,
   image assets/images/idh_logo.png, full-screen mode. Run generation.

4. android/app/build.gradle (or build.gradle.kts):
   - applicationId "com.idh.hr_app"
   - versionName "1.0.0"
   - versionCode 1
   - minSdkVersion 21
   - Confirm release config has shrinkResources + minifyEnabled true with proguard

5. AndroidManifest.xml:
   - android:label "MY HR APP"
   - INTERNET permission for image caching
   - Confirm no debug-only options

6. Run a full QA pass:
   - Open every single route from the dashboard
   - Verify no broken images, no RenderFlex overflows, no red error screens
   - Verify all SnackBars / modals / confettis work
   - Test on a 360x800 small phone size and a 411x914 large phone size
   - Force-stop and reopen, confirm persistence: mood, journal, points, missions,
     speakup submissions, RSVP'd events, shout-outs sent

7. Find and fix any bugs from QA.

8. Run flutter analyze one final time — must be zero issues.

9. Run flutter test — must pass.

10. Build the APK:
    flutter build apk --release --split-per-abi

11. Verify APK size for each ABI is under 60 MB. If not, run with
    --analyze-size, find the offenders, remove or compress.

12. Final report:
    - File count in lib/
    - Feature count
    - Total APK sizes
    - List of any known issues / future improvements
    - The path to share with stakeholders (build/app/outputs/flutter-apk/app-arm64-v8a-release.apk)
```

> **Final deliverable:** the APK file. To share:
> - Upload to Google Drive (anyone-with-link)
> - Or use Firebase App Distribution (free tier)
> - Or generate a QR code via diawi.com for in-person distribution

---

## When Things Go Wrong

| Symptom | Fix |
|---|---|
| "Target of URI doesn't exist: *.g.dart" or *.freezed.dart | `dart run build_runner build --delete-conflicting-outputs` |
| "AppDatabase not found" after Phase 0 | An old import path. Run `flutter analyze` — fix every offending import. |
| Codegen succeeds but app crashes on Drift open | The schema version is wrong. During dev, drop and recreate: uninstall the app from the emulator (or call `database.delete()` somewhere). |
| Out-of-context in Claude Code mid-phase | Start a new session. "Read CLAUDE.md. We're mid-Phase X — check git status and continue." |
| flutter pub get version conflict | Run `flutter pub outdated` and pick the latest compatible. Tell me which package and version. |
| APK over 60 MB | `flutter build apk --release --analyze-size` to find the heavy stuff. Usually Lottie files or uncompressed images. |
| Riverpod provider not found | The DI file wasn't created. Open features/X/di/X_providers.dart. |

---

## Estimated Time

| Phase | Hours |
|---|---|
| 0 — Audit & enhancements | 0:45 |
| 1 — Design system | 1:00 |
| 2 — Splash / Welcome / Sign-in | 1:00 |
| 3 — Dashboard shell | 1:00 |
| 4 — Newsletters (template) | 1:15 |
| 5 — Events + Branches + Recognition | 1:30 |
| 6 — Employees | 0:45 |
| 7 — Mood + Journal | 1:00 |
| 8 — Gamification | 1:15 |
| 9 — Surveys + Speakup + Wellbeing | 1:00 |
| 10 — Fun Hub games | 1:00 |
| 11 — Hubs + light features | 1:00 |
| 12 — Polish + APK | 1:00 |
| **Total focused work** | **~13 h** |

With reviewing, debugging, and breaks, plan for **18–20 hours** spread across
two days. The good news: there's no critical path — you can ship a credible
demo at the end of any phase from 8 onward.

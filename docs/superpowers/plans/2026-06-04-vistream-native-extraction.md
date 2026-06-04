# Vistream Native Extraction — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Rebuild Vistream as a native YouTube client that extracts video streams with `youtube_explode_dart` and plays them in a `media_kit` player — no WebView, no ads, no anti-adblock.

**Architecture:** Clean architecture on Riverpod + GoRouter. A single `YoutubeService` wraps `youtube_explode_dart`. Feature slices (`feed`, `search`, `watch`, `downloads`, `settings`) each have data/domain/presentation. Pure logic (model mapping, quality selection, SponsorBlock skipping) is unit-tested; network/player paths are manually verified.

**Tech Stack:** Flutter 3.38 / Dart 3.10, `youtube_explode_dart ^3.1.0`, `media_kit` (+ `media_kit_video`, `media_kit_libs_video`), `flutter_riverpod`, `go_router`, `http`, `shared_preferences`, `path_provider`.

**Branch:** `Vistream-Native` (WebView version preserved on `Vistream`).

---

## File Structure

```
lib/
├── main.dart                                  MODIFY: MediaKit.ensureInitialized + ProviderScope
├── app/
│   ├── app.dart                               MODIFY: title, theme (keep red)
│   └── router.dart                            REWRITE: ShellRoute bottom-nav (feed/search/downloads/settings) + /watch
├── core/
│   ├── di/core_providers.dart                 KEEP (logger only)
│   ├── logger/…                               KEEP
│   ├── navigation/…                           KEEP
│   ├── base/base_view_model.dart              KEEP
│   ├── result/resource.dart                   CREATE: Loading/Data/Error sealed type
│   ├── youtube/
│   │   └── youtube_service.dart               CREATE: single YoutubeExplode wrapper + provider
│   └── sponsorblock/
│       ├── sponsor_segment.dart               CREATE: model
│       └── sponsorblock_service.dart          CREATE: http fetch + provider
├── features/
│   ├── feed/
│   │   ├── domain/video_summary.dart          CREATE: list-card model
│   │   ├── data/feed_repository.dart          CREATE
│   │   ├── presentation/feed_view_model.dart  CREATE
│   │   ├── presentation/feed_screen.dart      CREATE
│   │   └── presentation/widgets/video_card.dart CREATE (shared by feed+search)
│   ├── search/
│   │   ├── data/search_repository.dart        CREATE
│   │   ├── presentation/search_view_model.dart CREATE
│   │   └── presentation/search_screen.dart    CREATE
│   ├── watch/
│   │   ├── domain/video_detail.dart           CREATE
│   │   ├── domain/stream_option.dart          CREATE
│   │   ├── domain/stream_selector.dart        CREATE: pure quality-pick logic (unit-tested)
│   │   ├── data/watch_repository.dart         CREATE
│   │   ├── presentation/watch_view_model.dart CREATE
│   │   ├── presentation/watch_screen.dart     CREATE
│   │   └── presentation/widgets/quality_sheet.dart CREATE
│   ├── downloads/
│   │   ├── domain/download_item.dart          CREATE
│   │   ├── data/download_service.dart         CREATE
│   │   ├── presentation/downloads_view_model.dart CREATE
│   │   └── presentation/downloads_screen.dart CREATE
│   └── settings/
│       ├── domain/app_settings.dart           CREATE (replaces privacy_settings)
│       ├── data/settings_service.dart         CREATE (replaces privacy_manager)
│       ├── presentation/settings_providers.dart CREATE
│       └── presentation/settings_screen.dart  REWRITE
└── (REMOVE) features/browser/, core/adblock/, core/privacy/, core/platform stays for PiP

test/
├── core/sponsorblock/sponsorblock_skip_test.dart
├── features/watch/stream_selector_test.dart
└── features/feed/video_summary_mapper_test.dart
```

---

## Phase 0 — Teardown & Dependencies

### Task 0.1: Remove WebView feature code

**Files:**
- Delete: `lib/features/browser/`, `lib/core/adblock/`, `lib/core/privacy/`
- Keep: `lib/core/platform/pip_helper.dart` (reused later)

- [ ] **Step 1: Delete the WebView directories**

```powershell
Remove-Item -Recurse -Force lib/features/browser, lib/core/adblock, lib/core/privacy
```

- [ ] **Step 2: Verify the PiP helper still exists**

Run: `Test-Path lib/core/platform/pip_helper.dart`
Expected: `True`

- [ ] **Step 3: Commit**

```powershell
git add -A
git commit -m "chore: remove WebView/adblock/privacy code for native rebuild"
```

### Task 0.2: Swap dependencies

**Files:**
- Modify: `pubspec.yaml`

- [ ] **Step 1: Edit `pubspec.yaml` dependencies block** to exactly:

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  flutter_riverpod: ^2.6.1
  go_router: ^14.8.1
  youtube_explode_dart: ^3.1.0
  media_kit: ^1.1.11
  media_kit_video: ^1.2.5
  media_kit_libs_video: ^1.0.5
  http: ^1.2.2
  shared_preferences: ^2.3.4
  path_provider: ^2.1.5
```

(Remove `flutter_inappwebview`.)

- [ ] **Step 2: Resolve**

Run: `flutter pub get`
Expected: `Got dependencies!` with no version-solve errors.

- [ ] **Step 3: Commit**

```powershell
git add pubspec.yaml pubspec.lock
git commit -m "deps: youtube_explode_dart + media_kit; drop inappwebview"
```

### Task 0.3: Initialize MediaKit in main.dart

**Files:**
- Modify: `lib/main.dart`

- [ ] **Step 1: Replace `lib/main.dart` with:**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:media_kit/media_kit.dart';

import 'package:vistream/app/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // media_kit must be initialized before any Player is created.
  MediaKit.ensureInitialized();
  runApp(const ProviderScope(child: VistreamApp()));
}
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/main.dart`
Expected: `No issues found!`

- [ ] **Step 3: Commit**

```powershell
git add lib/main.dart
git commit -m "feat: initialize media_kit at startup"
```

---

## Phase 1 — Core Foundation

### Task 1.1: Resource sealed type

**Files:**
- Create: `lib/core/result/resource.dart`
- Test: `test/core/result/resource_test.dart`

- [ ] **Step 1: Write the failing test**

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:vistream/core/result/resource.dart';

void main() {
  test('Resource pattern-matches each state', () {
    String describe(Resource<int> r) => switch (r) {
          ResourceLoading() => 'loading',
          ResourceData(:final data) => 'data:$data',
          ResourceError(:final message) => 'err:$message',
        };

    expect(describe(const ResourceLoading()), 'loading');
    expect(describe(const ResourceData(5)), 'data:5');
    expect(describe(const ResourceError('boom')), 'err:boom');
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/core/result/resource_test.dart`
Expected: FAIL — `resource.dart` does not exist.

- [ ] **Step 3: Create `lib/core/result/resource.dart`:**

```dart
/// One value representing the state of an async operation.
sealed class Resource<T> {
  const Resource();
}

class ResourceLoading<T> extends Resource<T> {
  const ResourceLoading();
}

class ResourceData<T> extends Resource<T> {
  const ResourceData(this.data);
  final T data;
}

class ResourceError<T> extends Resource<T> {
  const ResourceError(this.message);
  final String message;
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/core/result/resource_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```powershell
git add lib/core/result/resource.dart test/core/result/resource_test.dart
git commit -m "feat: Resource sealed type for async UI state"
```

### Task 1.2: YoutubeService (single client wrapper)

**Files:**
- Create: `lib/core/youtube/youtube_service.dart`

> Network-dependent; no unit test. Verified by feature tasks that use it.

- [ ] **Step 1: Create `lib/core/youtube/youtube_service.dart`:**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

/// Single shared YoutubeExplode client for the whole app.
/// Disposed with the provider container.
final youtubeServiceProvider = Provider<YoutubeExplode>((ref) {
  final yt = YoutubeExplode();
  ref.onDispose(yt.close);
  return yt;
});
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/core/youtube/youtube_service.dart`
Expected: `No issues found!`

- [ ] **Step 3: Commit**

```powershell
git add lib/core/youtube/youtube_service.dart
git commit -m "feat: shared YoutubeExplode client provider"
```

---

## Phase 2 — Domain Models & Mapping

### Task 2.1: VideoSummary model + mapper

**Files:**
- Create: `lib/features/feed/domain/video_summary.dart`
- Test: `test/features/feed/video_summary_mapper_test.dart`

- [ ] **Step 1: Write the failing test**

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:vistream/features/feed/domain/video_summary.dart';

void main() {
  test('formats duration as h:mm:ss / m:ss', () {
    expect(VideoSummary.formatDuration(const Duration(seconds: 75)), '1:15');
    expect(
      VideoSummary.formatDuration(const Duration(hours: 1, minutes: 2, seconds: 5)),
      '1:02:05',
    );
    expect(VideoSummary.formatDuration(null), '');
  });

  test('formats view counts compactly', () {
    expect(VideoSummary.formatViews(729000), '729K views');
    expect(VideoSummary.formatViews(2100000), '2.1M views');
    expect(VideoSummary.formatViews(950), '950 views');
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/feed/video_summary_mapper_test.dart`
Expected: FAIL — file missing.

- [ ] **Step 3: Create `lib/features/feed/domain/video_summary.dart`:**

```dart
/// Lightweight model for list cards (feed + search results).
class VideoSummary {
  const VideoSummary({
    required this.id,
    required this.title,
    required this.author,
    required this.thumbnailUrl,
    required this.duration,
    required this.viewCount,
  });

  final String id;
  final String title;
  final String author;
  final String thumbnailUrl;
  final Duration? duration;
  final int? viewCount;

  String get durationLabel => formatDuration(duration);
  String get viewsLabel => viewCount == null ? '' : formatViews(viewCount!);

  static String formatDuration(Duration? d) {
    if (d == null) return '';
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    final s = d.inSeconds.remainder(60);
    final ss = s.toString().padLeft(2, '0');
    if (h > 0) return '$h:${m.toString().padLeft(2, '0')}:$ss';
    return '$m:$ss';
  }

  static String formatViews(int v) {
    if (v >= 1000000) {
      final m = (v / 1000000);
      return '${m.toStringAsFixed(m >= 10 ? 0 : 1)}M views';
    }
    if (v >= 1000) {
      return '${(v / 1000).round()}K views';
    }
    return '$v views';
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/features/feed/video_summary_mapper_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```powershell
git add lib/features/feed/domain/video_summary.dart test/features/feed/video_summary_mapper_test.dart
git commit -m "feat: VideoSummary model with duration/views formatting"
```

### Task 2.2: Map explode Video → VideoSummary

**Files:**
- Create: `lib/features/feed/data/video_mapper.dart`

> Uses explode `Video` type; thin mapper, verified via feed integration.

- [ ] **Step 1: Create `lib/features/feed/data/video_mapper.dart`:**

```dart
import 'package:youtube_explode_dart/youtube_explode_dart.dart' as yt;
import 'package:vistream/features/feed/domain/video_summary.dart';

VideoSummary mapVideoToSummary(yt.Video v) {
  return VideoSummary(
    id: v.id.value,
    title: v.title,
    author: v.author,
    thumbnailUrl: v.thumbnails.mediumResUrl,
    duration: v.duration,
    viewCount: v.engagement.viewCount,
  );
}
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/features/feed/data/video_mapper.dart`
Expected: `No issues found!`

- [ ] **Step 3: Commit**

```powershell
git add lib/features/feed/data/video_mapper.dart
git commit -m "feat: map explode Video to VideoSummary"
```

---

## Phase 3 — Search Feature (built before Feed; Feed reuses it)

### Task 3.1: SearchRepository

**Files:**
- Create: `lib/features/search/data/search_repository.dart`

- [ ] **Step 1: Create `lib/features/search/data/search_repository.dart`:**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

import 'package:vistream/core/youtube/youtube_service.dart';
import 'package:vistream/features/feed/data/video_mapper.dart';
import 'package:vistream/features/feed/domain/video_summary.dart';

class SearchRepository {
  SearchRepository(this._yt);
  final YoutubeExplode _yt;

  Future<List<VideoSummary>> search(String query) async {
    final results = await _yt.search.search(query);
    return results.map(mapVideoToSummary).toList();
  }
}

final searchRepositoryProvider = Provider<SearchRepository>((ref) {
  return SearchRepository(ref.watch(youtubeServiceProvider));
});
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/features/search/data/search_repository.dart`
Expected: `No issues found!`

- [ ] **Step 3: Commit**

```powershell
git add lib/features/search/data/search_repository.dart
git commit -m "feat: SearchRepository via youtube_explode"
```

### Task 3.2: Shared VideoCard widget

**Files:**
- Create: `lib/features/feed/presentation/widgets/video_card.dart`

- [ ] **Step 1: Create `lib/features/feed/presentation/widgets/video_card.dart`:**

```dart
import 'package:flutter/material.dart';
import 'package:vistream/features/feed/domain/video_summary.dart';

class VideoCard extends StatelessWidget {
  const VideoCard({super.key, required this.video, required this.onTap});

  final VideoSummary video;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail with duration badge
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    video.thumbnailUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: theme.colorScheme.surfaceContainerHighest),
                  ),
                  if (video.durationLabel.isNotEmpty)
                    Positioned(
                      right: 6,
                      bottom: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          video.durationLabel,
                          style: const TextStyle(color: Colors.white, fontSize: 11),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 9, 12, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 17,
                    backgroundColor: theme.colorScheme.primaryContainer,
                    child: Text(
                      video.author.isNotEmpty ? video.author[0].toUpperCase() : '?',
                      style: TextStyle(color: theme.colorScheme.onPrimaryContainer),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          video.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          [video.author, video.viewsLabel]
                              .where((s) => s.isNotEmpty)
                              .join(' · '),
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/features/feed/presentation/widgets/video_card.dart`
Expected: `No issues found!`

- [ ] **Step 3: Commit**

```powershell
git add lib/features/feed/presentation/widgets/video_card.dart
git commit -m "feat: shared VideoCard widget"
```

### Task 3.3: SearchViewModel

**Files:**
- Create: `lib/features/search/presentation/search_view_model.dart`

- [ ] **Step 1: Create `lib/features/search/presentation/search_view_model.dart`:**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/core/result/resource.dart';
import 'package:vistream/features/feed/domain/video_summary.dart';
import 'package:vistream/features/search/data/search_repository.dart';

class SearchViewModel extends StateNotifier<Resource<List<VideoSummary>>> {
  SearchViewModel(this._repo) : super(const ResourceData([]));
  final SearchRepository _repo;

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      state = const ResourceData([]);
      return;
    }
    state = const ResourceLoading();
    try {
      final results = await _repo.search(query.trim());
      state = ResourceData(results);
    } catch (e) {
      state = ResourceError('Search failed: $e');
    }
  }
}

final searchViewModelProvider =
    StateNotifierProvider<SearchViewModel, Resource<List<VideoSummary>>>((ref) {
  return SearchViewModel(ref.watch(searchRepositoryProvider));
});
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/features/search/presentation/search_view_model.dart`
Expected: `No issues found!`

- [ ] **Step 3: Commit**

```powershell
git add lib/features/search/presentation/search_view_model.dart
git commit -m "feat: SearchViewModel"
```

### Task 3.4: SearchScreen

**Files:**
- Create: `lib/features/search/presentation/search_screen.dart`

- [ ] **Step 1: Create `lib/features/search/presentation/search_screen.dart`:**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:vistream/core/result/resource.dart';
import 'package:vistream/features/feed/presentation/widgets/video_card.dart';
import 'package:vistream/features/search/presentation/search_view_model.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});
  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchViewModelProvider);
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          decoration: const InputDecoration(
            hintText: 'Search videos…',
            border: InputBorder.none,
          ),
          onSubmitted: (q) =>
              ref.read(searchViewModelProvider.notifier).search(q),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => ref
                .read(searchViewModelProvider.notifier)
                .search(_controller.text),
          ),
        ],
      ),
      body: switch (state) {
        ResourceLoading() => const Center(child: CircularProgressIndicator()),
        ResourceError(:final message) => Center(child: Text(message)),
        ResourceData(:final data) when data.isEmpty =>
          const Center(child: Text('Type a query and hit search')),
        ResourceData(:final data) => ListView.builder(
            padding: const EdgeInsets.only(top: 8),
            itemCount: data.length,
            itemBuilder: (_, i) => VideoCard(
              video: data[i],
              onTap: () => context.push('/watch/${data[i].id}'),
            ),
          ),
      },
    );
  }
}
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/features/search/presentation/search_screen.dart`
Expected: `No issues found!`

- [ ] **Step 3: Commit**

```powershell
git add lib/features/search/presentation/search_screen.dart
git commit -m "feat: SearchScreen"
```

---

## Phase 4 — Feed Feature

> v1 feed = results of a broad search query per selected category chip
> (explode has no public "trending" without a region client; a category
> search is simple, reliable, and reuses SearchRepository).

### Task 4.1: FeedViewModel

**Files:**
- Create: `lib/features/feed/presentation/feed_view_model.dart`

- [ ] **Step 1: Create `lib/features/feed/presentation/feed_view_model.dart`:**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/core/result/resource.dart';
import 'package:vistream/features/feed/domain/video_summary.dart';
import 'package:vistream/features/search/data/search_repository.dart';

const feedCategories = ['Trending', 'Music', 'Gaming', 'News', 'Tech'];

class FeedViewModel extends StateNotifier<Resource<List<VideoSummary>>> {
  FeedViewModel(this._repo) : super(const ResourceLoading()) {
    load(feedCategories.first);
  }
  final SearchRepository _repo;

  Future<void> load(String category) async {
    state = const ResourceLoading();
    try {
      // "Trending" maps to a popular query; others use the chip text.
      final query = category == 'Trending' ? 'trending' : category;
      final results = await _repo.search(query);
      state = ResourceData(results);
    } catch (e) {
      state = ResourceError('Failed to load feed: $e');
    }
  }
}

final feedViewModelProvider =
    StateNotifierProvider<FeedViewModel, Resource<List<VideoSummary>>>((ref) {
  return FeedViewModel(ref.watch(searchRepositoryProvider));
});
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/features/feed/presentation/feed_view_model.dart`
Expected: `No issues found!`

- [ ] **Step 3: Commit**

```powershell
git add lib/features/feed/presentation/feed_view_model.dart
git commit -m "feat: FeedViewModel with category chips"
```

### Task 4.2: FeedScreen

**Files:**
- Create: `lib/features/feed/presentation/feed_screen.dart`

- [ ] **Step 1: Create `lib/features/feed/presentation/feed_screen.dart`:**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:vistream/core/result/resource.dart';
import 'package:vistream/features/feed/presentation/feed_view_model.dart';
import 'package:vistream/features/feed/presentation/widgets/video_card.dart';

class FeedScreen extends ConsumerStatefulWidget {
  const FeedScreen({super.key});
  @override
  ConsumerState<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends ConsumerState<FeedScreen> {
  String _selected = feedCategories.first;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(feedViewModelProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vistream'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.push('/search'),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: feedCategories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final cat = feedCategories[i];
                return Center(
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: _selected == cat,
                    onSelected: (_) {
                      setState(() => _selected = cat);
                      ref.read(feedViewModelProvider.notifier).load(cat);
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: switch (state) {
              ResourceLoading() =>
                const Center(child: CircularProgressIndicator()),
              ResourceError(:final message) => Center(child: Text(message)),
              ResourceData(:final data) => RefreshIndicator(
                  onRefresh: () =>
                      ref.read(feedViewModelProvider.notifier).load(_selected),
                  child: ListView.builder(
                    padding: const EdgeInsets.only(top: 8),
                    itemCount: data.length,
                    itemBuilder: (_, i) => VideoCard(
                      video: data[i],
                      onTap: () => context.push('/watch/${data[i].id}'),
                    ),
                  ),
                ),
            },
          ),
        ],
      ),
    );
  }
}
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/features/feed/presentation/feed_screen.dart`
Expected: `No issues found!`

- [ ] **Step 3: Commit**

```powershell
git add lib/features/feed/presentation/feed_screen.dart
git commit -m "feat: FeedScreen with category chips"
```

---

## Phase 5 — Watch Feature (the core)

### Task 5.1: StreamOption + VideoDetail models

**Files:**
- Create: `lib/features/watch/domain/stream_option.dart`
- Create: `lib/features/watch/domain/video_detail.dart`

- [ ] **Step 1: Create `lib/features/watch/domain/stream_option.dart`:**

```dart
/// A selectable video-only stream (paired with best audio at playback).
class StreamOption {
  const StreamOption({
    required this.qualityLabel,
    required this.videoUrl,
    required this.heightPx,
  });

  final String qualityLabel; // e.g. "720p"
  final String videoUrl;
  final int heightPx;
}
```

- [ ] **Step 2: Create `lib/features/watch/domain/video_detail.dart`:**

```dart
import 'package:vistream/features/watch/domain/stream_option.dart';

class VideoDetail {
  const VideoDetail({
    required this.id,
    required this.title,
    required this.author,
    required this.channelId,
    required this.viewCount,
    required this.likeCount,
    required this.audioUrl,
    required this.qualities,
  });

  final String id;
  final String title;
  final String author;
  final String channelId;
  final int? viewCount;
  final int? likeCount;
  final String audioUrl; // best audio-only stream URL
  final List<StreamOption> qualities; // sorted best→worst
}
```

- [ ] **Step 3: Verify both compile**

Run: `flutter analyze lib/features/watch/domain/`
Expected: `No issues found!`

- [ ] **Step 4: Commit**

```powershell
git add lib/features/watch/domain/
git commit -m "feat: VideoDetail and StreamOption models"
```

### Task 5.2: StreamSelector (pure logic, unit-tested)

**Files:**
- Create: `lib/features/watch/domain/stream_selector.dart`
- Test: `test/features/watch/stream_selector_test.dart`

- [ ] **Step 1: Write the failing test**

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:vistream/features/watch/domain/stream_option.dart';
import 'package:vistream/features/watch/domain/stream_selector.dart';

void main() {
  final options = [
    const StreamOption(qualityLabel: '360p', videoUrl: 'a', heightPx: 360),
    const StreamOption(qualityLabel: '1080p', videoUrl: 'b', heightPx: 1080),
    const StreamOption(qualityLabel: '720p', videoUrl: 'c', heightPx: 720),
  ];

  test('picks exact match when preferred height exists', () {
    final pick = StreamSelector.pick(options, preferredHeight: 720);
    expect(pick.qualityLabel, '720p');
  });

  test('falls back to the highest at-or-below preferred', () {
    final pick = StreamSelector.pick(options, preferredHeight: 900);
    expect(pick.qualityLabel, '720p');
  });

  test('falls back to lowest when preferred is below all', () {
    final pick = StreamSelector.pick(options, preferredHeight: 144);
    expect(pick.qualityLabel, '360p');
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/features/watch/stream_selector_test.dart`
Expected: FAIL — file missing.

- [ ] **Step 3: Create `lib/features/watch/domain/stream_selector.dart`:**

```dart
import 'package:vistream/features/watch/domain/stream_option.dart';

class StreamSelector {
  /// Pick the best option at or below [preferredHeight]; if none, the lowest.
  /// Assumes [options] is non-empty.
  static StreamOption pick(List<StreamOption> options,
      {required int preferredHeight}) {
    final sorted = [...options]..sort((a, b) => a.heightPx.compareTo(b.heightPx));
    StreamOption? best;
    for (final o in sorted) {
      if (o.heightPx <= preferredHeight) best = o;
    }
    return best ?? sorted.first;
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/features/watch/stream_selector_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```powershell
git add lib/features/watch/domain/stream_selector.dart test/features/watch/stream_selector_test.dart
git commit -m "feat: StreamSelector quality-pick logic"
```

### Task 5.3: WatchRepository (extraction)

**Files:**
- Create: `lib/features/watch/data/watch_repository.dart`

- [ ] **Step 1: Create `lib/features/watch/data/watch_repository.dart`:**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

import 'package:vistream/core/youtube/youtube_service.dart';
import 'package:vistream/features/watch/domain/stream_option.dart';
import 'package:vistream/features/watch/domain/video_detail.dart';

class WatchRepository {
  WatchRepository(this._yt);
  final YoutubeExplode _yt;

  Future<VideoDetail> getDetail(String videoId) async {
    final video = await _yt.videos.get(videoId);
    final manifest = await _yt.videos.streamsClient.getManifest(videoId);

    // Best audio-only stream.
    final audio = manifest.audioOnly.withHighestBitrate();

    // Video-only streams → quality options (de-duplicated by height).
    final seen = <int>{};
    final qualities = <StreamOption>[];
    final sortedVideo = manifest.videoOnly.sortByVideoQuality();
    for (final s in sortedVideo) {
      final h = s.videoResolution.height;
      if (seen.add(h)) {
        qualities.add(StreamOption(
          qualityLabel: s.qualityLabel,
          videoUrl: s.url.toString(),
          heightPx: h,
        ));
      }
    }

    return VideoDetail(
      id: video.id.value,
      title: video.title,
      author: video.author,
      channelId: video.channelId.value,
      viewCount: video.engagement.viewCount,
      likeCount: video.engagement.likeCount,
      audioUrl: audio.url.toString(),
      qualities: qualities, // already best→worst
    );
  }
}

final watchRepositoryProvider = Provider<WatchRepository>((ref) {
  return WatchRepository(ref.watch(youtubeServiceProvider));
});
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/features/watch/data/watch_repository.dart`
Expected: `No issues found!`

> If `sortByVideoQuality()` or `withHighestBitrate()` names differ in 3.1.0,
> the analyzer will flag it — fix to the actual extension method name shown
> in the error before committing.

- [ ] **Step 3: Commit**

```powershell
git add lib/features/watch/data/watch_repository.dart
git commit -m "feat: WatchRepository extracts streams via explode"
```

### Task 5.4: PlayerController (media_kit wrapper)

**Files:**
- Create: `lib/features/watch/data/player_controller.dart`

- [ ] **Step 1: Create `lib/features/watch/data/player_controller.dart`:**

```dart
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

/// Wraps a media_kit Player playing a video-only stream with a separate
/// audio track (so we get >720p without server-side muxing).
class PlayerController {
  PlayerController() {
    player = Player();
    videoController = VideoController(player);
  }

  late final Player player;
  late final VideoController videoController;

  Future<void> open(String videoUrl, String audioUrl) async {
    await player.open(Media(videoUrl), play: false);
    await player.setAudioTrack(AudioTrack.uri(audioUrl));
    await player.play();
  }

  Future<void> switchQuality(String videoUrl, String audioUrl) async {
    final pos = player.state.position;
    await player.open(Media(videoUrl), play: false);
    await player.setAudioTrack(AudioTrack.uri(audioUrl));
    await player.seek(pos);
    await player.play();
  }

  Stream<Duration> get positionStream => player.stream.position;

  Future<void> dispose() => player.dispose();
}
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/features/watch/data/player_controller.dart`
Expected: `No issues found!`

- [ ] **Step 3: Commit**

```powershell
git add lib/features/watch/data/player_controller.dart
git commit -m "feat: PlayerController (media_kit, separate audio track)"
```

### Task 5.5: WatchViewModel

**Files:**
- Create: `lib/features/watch/presentation/watch_view_model.dart`

- [ ] **Step 1: Create `lib/features/watch/presentation/watch_view_model.dart`:**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/core/result/resource.dart';
import 'package:vistream/core/sponsorblock/sponsor_segment.dart';
import 'package:vistream/core/sponsorblock/sponsorblock_service.dart';
import 'package:vistream/features/settings/presentation/settings_providers.dart';
import 'package:vistream/features/watch/data/player_controller.dart';
import 'package:vistream/features/watch/data/watch_repository.dart';
import 'package:vistream/features/watch/domain/stream_option.dart';
import 'package:vistream/features/watch/domain/stream_selector.dart';
import 'package:vistream/features/watch/domain/video_detail.dart';

class WatchState {
  const WatchState({
    required this.detail,
    required this.current,
    required this.segments,
  });
  final VideoDetail detail;
  final StreamOption current;
  final List<SponsorSegment> segments;
}

class WatchViewModel extends StateNotifier<Resource<WatchState>> {
  WatchViewModel(this._repo, this._sponsor, this._controller, this._preferredHeight)
      : super(const ResourceLoading());

  final WatchRepository _repo;
  final SponsorBlockService _sponsor;
  final PlayerController _controller;
  final int _preferredHeight;

  PlayerController get controller => _controller;

  Future<void> load(String videoId) async {
    state = const ResourceLoading();
    try {
      final detail = await _repo.getDetail(videoId);
      final current =
          StreamSelector.pick(detail.qualities, preferredHeight: _preferredHeight);
      await _controller.open(current.videoUrl, detail.audioUrl);

      // SponsorBlock loads in parallel; failure is non-fatal.
      List<SponsorSegment> segments = [];
      try {
        segments = await _sponsor.getSegments(videoId);
      } catch (_) {}

      _attachAutoSkip(segments);
      state = ResourceData(
          WatchState(detail: detail, current: current, segments: segments));
    } catch (e) {
      state = ResourceError('Could not play video: $e');
    }
  }

  void _attachAutoSkip(List<SponsorSegment> segments) {
    if (segments.isEmpty) return;
    _controller.positionStream.listen((pos) {
      final t = pos.inMilliseconds / 1000.0;
      for (final seg in segments) {
        if (t >= seg.start && t < seg.end - 0.4) {
          _controller.player.seek(Duration(milliseconds: (seg.end * 1000).round()));
          break;
        }
      }
    });
  }

  Future<void> changeQuality(StreamOption option) async {
    final s = state;
    if (s is! ResourceData<WatchState>) return;
    await _controller.switchQuality(option.videoUrl, s.data.detail.audioUrl);
    state = ResourceData(WatchState(
      detail: s.data.detail,
      current: option,
      segments: s.data.segments,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

/// family by videoId so each watch screen gets its own player.
final watchViewModelProvider = StateNotifierProvider.family
    .autoDispose<WatchViewModel, Resource<WatchState>, String>((ref, videoId) {
  final vm = WatchViewModel(
    ref.watch(watchRepositoryProvider),
    ref.watch(sponsorBlockServiceProvider),
    PlayerController(),
    ref.watch(preferredHeightProvider),
  );
  vm.load(videoId);
  return vm;
});
```

- [ ] **Step 2: Verify it compiles** (will fail until Phase 6 + settings providers exist — that's expected; this task is committed after those.)

Run: `flutter analyze lib/features/watch/presentation/watch_view_model.dart`
Expected: errors only about `sponsor_segment`, `sponsorblock_service`, `settings_providers` (created in Phase 6 / Task 8.x). No other errors.

- [ ] **Step 3: Commit**

```powershell
git add lib/features/watch/presentation/watch_view_model.dart
git commit -m "feat: WatchViewModel (load, auto-skip, quality switch)"
```

### Task 5.6: WatchScreen + quality sheet

**Files:**
- Create: `lib/features/watch/presentation/widgets/quality_sheet.dart`
- Create: `lib/features/watch/presentation/watch_screen.dart`

- [ ] **Step 1: Create `lib/features/watch/presentation/widgets/quality_sheet.dart`:**

```dart
import 'package:flutter/material.dart';
import 'package:vistream/features/watch/domain/stream_option.dart';

Future<StreamOption?> showQualitySheet(
  BuildContext context,
  List<StreamOption> options,
  StreamOption current,
) {
  return showModalBottomSheet<StreamOption>(
    context: context,
    builder: (_) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Quality', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          for (final o in options)
            ListTile(
              title: Text(o.qualityLabel),
              trailing: o.heightPx == current.heightPx
                  ? const Icon(Icons.check)
                  : null,
              onTap: () => Navigator.pop(context, o),
            ),
        ],
      ),
    ),
  );
}
```

- [ ] **Step 2: Create `lib/features/watch/presentation/watch_screen.dart`:**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:media_kit_video/media_kit_video.dart';

import 'package:vistream/core/result/resource.dart';
import 'package:vistream/features/feed/domain/video_summary.dart';
import 'package:vistream/features/watch/presentation/watch_view_model.dart';
import 'package:vistream/features/watch/presentation/widgets/quality_sheet.dart';

class WatchScreen extends ConsumerWidget {
  const WatchScreen({super.key, required this.videoId});
  final String videoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(watchViewModelProvider(videoId));
    final vm = ref.read(watchViewModelProvider(videoId).notifier);
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: switch (state) {
          ResourceLoading() => const Center(child: CircularProgressIndicator()),
          ResourceError(:final message) => Center(child: Text(message)),
          ResourceData(:final data) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Video(controller: vm.controller.videoController),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(14),
                    children: [
                      Text(data.detail.title,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(
                        VideoSummary.formatViews(data.detail.viewCount ?? 0),
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          OutlinedButton.icon(
                            onPressed: () async {
                              final pick = await showQualitySheet(
                                  context, data.detail.qualities, data.current);
                              if (pick != null) vm.changeQuality(pick);
                            },
                            icon: const Icon(Icons.high_quality, size: 18),
                            label: Text(data.current.qualityLabel),
                          ),
                          const SizedBox(width: 8),
                          Text('${data.segments.length} sponsor segs',
                              style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
        },
      ),
    );
  }
}
```

- [ ] **Step 3: Verify both compile**

Run: `flutter analyze lib/features/watch/presentation/`
Expected: `No issues found!` (after Phase 6 + settings exist).

- [ ] **Step 4: Commit**

```powershell
git add lib/features/watch/presentation/
git commit -m "feat: WatchScreen with native player + quality sheet"
```

---

## Phase 6 — SponsorBlock (Dart port)

### Task 6.1: SponsorSegment model + skip logic test

**Files:**
- Create: `lib/core/sponsorblock/sponsor_segment.dart`
- Test: `test/core/sponsorblock/sponsorblock_skip_test.dart`

- [ ] **Step 1: Write the failing test**

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:vistream/core/sponsorblock/sponsor_segment.dart';

void main() {
  final segs = [
    const SponsorSegment(start: 10, end: 20, category: 'sponsor'),
    const SponsorSegment(start: 50, end: 55, category: 'intro'),
  ];

  test('finds the segment containing a timestamp', () {
    expect(SponsorSegment.activeAt(segs, 12)?.category, 'sponsor');
    expect(SponsorSegment.activeAt(segs, 52)?.category, 'intro');
  });

  test('returns null outside any segment', () {
    expect(SponsorSegment.activeAt(segs, 5), isNull);
    expect(SponsorSegment.activeAt(segs, 30), isNull);
  });

  test('treats the last 0.4s as already past (avoids seek loop)', () {
    expect(SponsorSegment.activeAt(segs, 19.9), isNull);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/core/sponsorblock/sponsorblock_skip_test.dart`
Expected: FAIL — file missing.

- [ ] **Step 3: Create `lib/core/sponsorblock/sponsor_segment.dart`:**

```dart
class SponsorSegment {
  const SponsorSegment({
    required this.start,
    required this.end,
    required this.category,
  });

  final double start; // seconds
  final double end; // seconds
  final String category;

  /// The segment active at [t] seconds, or null. The last 0.4s is treated as
  /// already past so the auto-skip seek doesn't re-trigger on the same frame.
  static SponsorSegment? activeAt(List<SponsorSegment> segs, double t) {
    for (final s in segs) {
      if (t >= s.start && t < s.end - 0.4) return s;
    }
    return null;
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/core/sponsorblock/sponsorblock_skip_test.dart`
Expected: PASS.

- [ ] **Step 5: Refactor WatchViewModel._attachAutoSkip to use `SponsorSegment.activeAt`** (replace the inline loop):

```dart
  void _attachAutoSkip(List<SponsorSegment> segments) {
    if (segments.isEmpty) return;
    _controller.positionStream.listen((pos) {
      final t = pos.inMilliseconds / 1000.0;
      final seg = SponsorSegment.activeAt(segments, t);
      if (seg != null) {
        _controller.player.seek(Duration(milliseconds: (seg.end * 1000).round()));
      }
    });
  }
```

- [ ] **Step 6: Commit**

```powershell
git add lib/core/sponsorblock/sponsor_segment.dart test/core/sponsorblock/sponsorblock_skip_test.dart lib/features/watch/presentation/watch_view_model.dart
git commit -m "feat: SponsorSegment model + tested skip logic"
```

### Task 6.2: SponsorBlockService (http)

**Files:**
- Create: `lib/core/sponsorblock/sponsorblock_service.dart`

- [ ] **Step 1: Create `lib/core/sponsorblock/sponsorblock_service.dart`:**

```dart
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import 'package:vistream/core/sponsorblock/sponsor_segment.dart';

class SponsorBlockService {
  static const _base = 'https://sponsor.ajay.app/api/skipSegments';
  static const _cats =
      '["sponsor","selfpromo","interaction","intro","outro","music_offtopic"]';

  Future<List<SponsorSegment>> getSegments(String videoId) async {
    final uri = Uri.parse('$_base?videoID=$videoId&categories=$_cats');
    final res = await http.get(uri);
    if (res.statusCode != 200) return [];
    final data = jsonDecode(res.body) as List<dynamic>;
    return data.map((e) {
      final seg = (e as Map<String, dynamic>)['segment'] as List<dynamic>;
      return SponsorSegment(
        start: (seg[0] as num).toDouble(),
        end: (seg[1] as num).toDouble(),
        category: e['category'] as String,
      );
    }).toList();
  }
}

final sponsorBlockServiceProvider =
    Provider<SponsorBlockService>((ref) => SponsorBlockService());
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/core/sponsorblock/sponsorblock_service.dart`
Expected: `No issues found!`

- [ ] **Step 3: Commit**

```powershell
git add lib/core/sponsorblock/sponsorblock_service.dart
git commit -m "feat: SponsorBlockService (Dart http port)"
```

---

## Phase 7 — Settings

### Task 7.1: AppSettings + SettingsService

**Files:**
- Create: `lib/features/settings/domain/app_settings.dart`
- Create: `lib/features/settings/data/settings_service.dart`

- [ ] **Step 1: Create `lib/features/settings/domain/app_settings.dart`:**

```dart
class AppSettings {
  const AppSettings({
    this.preferredHeight = 720,
    this.sponsorBlock = true,
    this.backgroundAudio = true,
  });

  final int preferredHeight; // 360/480/720/1080
  final bool sponsorBlock;
  final bool backgroundAudio;

  AppSettings copyWith({
    int? preferredHeight,
    bool? sponsorBlock,
    bool? backgroundAudio,
  }) =>
      AppSettings(
        preferredHeight: preferredHeight ?? this.preferredHeight,
        sponsorBlock: sponsorBlock ?? this.sponsorBlock,
        backgroundAudio: backgroundAudio ?? this.backgroundAudio,
      );
}
```

- [ ] **Step 2: Create `lib/features/settings/data/settings_service.dart`:**

```dart
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vistream/features/settings/domain/app_settings.dart';

class SettingsService {
  static const _kHeight = 'pref_height';
  static const _kSponsor = 'pref_sponsorblock';
  static const _kBgAudio = 'pref_bg_audio';

  static Future<AppSettings> load() async {
    final p = await SharedPreferences.getInstance();
    return AppSettings(
      preferredHeight: p.getInt(_kHeight) ?? 720,
      sponsorBlock: p.getBool(_kSponsor) ?? true,
      backgroundAudio: p.getBool(_kBgAudio) ?? true,
    );
  }

  static Future<void> save(AppSettings s) async {
    final p = await SharedPreferences.getInstance();
    await Future.wait([
      p.setInt(_kHeight, s.preferredHeight),
      p.setBool(_kSponsor, s.sponsorBlock),
      p.setBool(_kBgAudio, s.backgroundAudio),
    ]);
  }
}
```

- [ ] **Step 3: Verify both compile**

Run: `flutter analyze lib/features/settings/domain/ lib/features/settings/data/`
Expected: `No issues found!`

- [ ] **Step 4: Commit**

```powershell
git add lib/features/settings/domain/ lib/features/settings/data/
git commit -m "feat: AppSettings model + SettingsService"
```

### Task 7.2: Settings providers (incl. preferredHeightProvider used by Watch)

**Files:**
- Create: `lib/features/settings/presentation/settings_providers.dart`
- Modify: `lib/main.dart` (load settings, override provider)

- [ ] **Step 1: Create `lib/features/settings/presentation/settings_providers.dart`:**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vistream/features/settings/domain/app_settings.dart';

/// Overridden in main() with the persisted value.
final appSettingsProvider =
    StateProvider<AppSettings>((ref) => const AppSettings());

/// Convenience selector used by the watch feature.
final preferredHeightProvider =
    Provider<int>((ref) => ref.watch(appSettingsProvider).preferredHeight);
```

- [ ] **Step 2: Update `lib/main.dart` to load + override:**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:media_kit/media_kit.dart';

import 'package:vistream/app/app.dart';
import 'package:vistream/features/settings/data/settings_service.dart';
import 'package:vistream/features/settings/presentation/settings_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  final settings = await SettingsService.load();
  runApp(
    ProviderScope(
      overrides: [appSettingsProvider.overrideWith((ref) => settings)],
      child: const VistreamApp(),
    ),
  );
}
```

- [ ] **Step 3: Verify it compiles**

Run: `flutter analyze lib/main.dart lib/features/settings/presentation/settings_providers.dart`
Expected: `No issues found!`

- [ ] **Step 4: Commit**

```powershell
git add lib/main.dart lib/features/settings/presentation/settings_providers.dart
git commit -m "feat: settings providers + load at startup"
```

### Task 7.3: SettingsScreen

**Files:**
- Create: `lib/features/settings/presentation/settings_screen.dart`

- [ ] **Step 1: Create `lib/features/settings/presentation/settings_screen.dart`:**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/features/settings/data/settings_service.dart';
import 'package:vistream/features/settings/presentation/settings_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(appSettingsProvider);
    final notifier = ref.read(appSettingsProvider.notifier);
    void update(s2) {
      notifier.state = s2;
      SettingsService.save(s2);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), centerTitle: true),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Default quality'),
            subtitle: Text('${s.preferredHeight}p'),
            trailing: DropdownButton<int>(
              value: s.preferredHeight,
              items: const [
                DropdownMenuItem(value: 360, child: Text('360p')),
                DropdownMenuItem(value: 480, child: Text('480p')),
                DropdownMenuItem(value: 720, child: Text('720p')),
                DropdownMenuItem(value: 1080, child: Text('1080p')),
              ],
              onChanged: (v) =>
                  v == null ? null : update(s.copyWith(preferredHeight: v)),
            ),
          ),
          SwitchListTile(
            title: const Text('SponsorBlock'),
            subtitle: const Text('Auto-skip sponsor segments'),
            value: s.sponsorBlock,
            onChanged: (v) => update(s.copyWith(sponsorBlock: v)),
          ),
          SwitchListTile(
            title: const Text('Background audio'),
            subtitle: const Text('Keep playing when minimized'),
            value: s.backgroundAudio,
            onChanged: (v) => update(s.copyWith(backgroundAudio: v)),
          ),
          const Divider(),
          const ListTile(
            title: Text('Vistream'),
            subtitle: Text('v2.0.0 — native extraction · no ads · no tracking'),
          ),
        ],
      ),
    );
  }
}
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/features/settings/presentation/settings_screen.dart`
Expected: `No issues found!`

- [ ] **Step 3: Commit**

```powershell
git add lib/features/settings/presentation/settings_screen.dart
git commit -m "feat: SettingsScreen (quality, SponsorBlock, bg audio)"
```

---

## Phase 8 — Downloads

### Task 8.1: DownloadItem + DownloadService

**Files:**
- Create: `lib/features/downloads/domain/download_item.dart`
- Create: `lib/features/downloads/data/download_service.dart`

- [ ] **Step 1: Create `lib/features/downloads/domain/download_item.dart`:**

```dart
class DownloadItem {
  const DownloadItem({
    required this.videoId,
    required this.title,
    required this.filePath,
  });
  final String videoId;
  final String title;
  final String filePath;
}
```

- [ ] **Step 2: Create `lib/features/downloads/data/download_service.dart`:**

```dart
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

import 'package:vistream/core/youtube/youtube_service.dart';
import 'package:vistream/features/downloads/domain/download_item.dart';

class DownloadService {
  DownloadService(this._yt);
  final YoutubeExplode _yt;

  /// Downloads the muxed stream (single file) for offline playback.
  /// Muxed caps at ~720p but is one file — ideal for simple offline.
  Future<DownloadItem> download(String videoId) async {
    final video = await _yt.videos.get(videoId);
    final manifest = await _yt.videos.streamsClient.getManifest(videoId);
    final stream = manifest.muxed.withHighestBitrate();

    final dir = await getApplicationDocumentsDirectory();
    final safe = video.title.replaceAll(RegExp(r'[^\w\s-]'), '').trim();
    final path = '${dir.path}/$safe-$videoId.mp4';
    final file = File(path);
    final sink = file.openWrite();
    await _yt.videos.streamsClient.get(stream).pipe(sink);
    await sink.flush();
    await sink.close();

    return DownloadItem(videoId: videoId, title: video.title, filePath: path);
  }
}

final downloadServiceProvider = Provider<DownloadService>((ref) {
  return DownloadService(ref.watch(youtubeServiceProvider));
});
```

- [ ] **Step 3: Verify both compile**

Run: `flutter analyze lib/features/downloads/`
Expected: `No issues found!`

- [ ] **Step 4: Commit**

```powershell
git add lib/features/downloads/domain/ lib/features/downloads/data/
git commit -m "feat: DownloadService (muxed offline download)"
```

### Task 8.2: DownloadsViewModel + Screen

**Files:**
- Create: `lib/features/downloads/presentation/downloads_view_model.dart`
- Create: `lib/features/downloads/presentation/downloads_screen.dart`

- [ ] **Step 1: Create `lib/features/downloads/presentation/downloads_view_model.dart`:**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vistream/features/downloads/domain/download_item.dart';

/// In-memory list for v1 (persisting the index is a later enhancement).
class DownloadsViewModel extends StateNotifier<List<DownloadItem>> {
  DownloadsViewModel() : super([]);
  void add(DownloadItem item) => state = [...state, item];
}

final downloadsViewModelProvider =
    StateNotifierProvider<DownloadsViewModel, List<DownloadItem>>((ref) {
  return DownloadsViewModel();
});
```

- [ ] **Step 2: Create `lib/features/downloads/presentation/downloads_screen.dart`:**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vistream/features/downloads/presentation/downloads_view_model.dart';

class DownloadsScreen extends ConsumerWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(downloadsViewModelProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Downloads'), centerTitle: true),
      body: items.isEmpty
          ? const Center(child: Text('No downloads yet'))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) => ListTile(
                leading: const Icon(Icons.play_circle_outline),
                title: Text(items[i].title, maxLines: 2),
                subtitle: const Text('Tap to play offline'),
              ),
            ),
    );
  }
}
```

- [ ] **Step 3: Verify both compile**

Run: `flutter analyze lib/features/downloads/presentation/`
Expected: `No issues found!`

- [ ] **Step 4: Commit**

```powershell
git add lib/features/downloads/presentation/
git commit -m "feat: Downloads list (view model + screen)"
```

### Task 8.3: Wire a download button into WatchScreen

**Files:**
- Modify: `lib/features/watch/presentation/watch_screen.dart` (add button in the action row)

- [ ] **Step 1: In the `Row` of action buttons (after the quality button), add:**

```dart
                          const SizedBox(width: 8),
                          FilledButton.icon(
                            onPressed: () async {
                              final messenger = ScaffoldMessenger.of(context);
                              messenger.showSnackBar(const SnackBar(
                                  content: Text('Downloading…')));
                              try {
                                final item = await ref
                                    .read(downloadServiceProvider)
                                    .download(videoId);
                                ref
                                    .read(downloadsViewModelProvider.notifier)
                                    .add(item);
                                messenger.showSnackBar(const SnackBar(
                                    content: Text('Saved for offline')));
                              } catch (e) {
                                messenger.showSnackBar(
                                    SnackBar(content: Text('Download failed: $e')));
                              }
                            },
                            icon: const Icon(Icons.download, size: 18),
                            label: const Text('Download'),
                          ),
```

- [ ] **Step 2: Add imports at top of `watch_screen.dart`:**

```dart
import 'package:vistream/features/downloads/data/download_service.dart';
import 'package:vistream/features/downloads/presentation/downloads_view_model.dart';
```

- [ ] **Step 3: Verify it compiles**

Run: `flutter analyze lib/features/watch/presentation/watch_screen.dart`
Expected: `No issues found!`

- [ ] **Step 4: Commit**

```powershell
git add lib/features/watch/presentation/watch_screen.dart
git commit -m "feat: download button on watch screen"
```

---

## Phase 9 — Routing & Navigation Shell

### Task 9.1: Rewrite router with bottom-nav ShellRoute

**Files:**
- Rewrite: `lib/app/router.dart`

- [ ] **Step 1: Replace `lib/app/router.dart` with:**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:vistream/features/downloads/presentation/downloads_screen.dart';
import 'package:vistream/features/feed/presentation/feed_screen.dart';
import 'package:vistream/features/search/presentation/search_screen.dart';
import 'package:vistream/features/settings/presentation/settings_screen.dart';
import 'package:vistream/features/watch/presentation/watch_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/feed',
    routes: [
      ShellRoute(
        builder: (context, state, child) => _ScaffoldWithNav(child: child),
        routes: [
          GoRoute(path: '/feed', builder: (_, __) => const FeedScreen()),
          GoRoute(path: '/downloads', builder: (_, __) => const DownloadsScreen()),
          GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
        ],
      ),
      GoRoute(path: '/search', builder: (_, __) => const SearchScreen()),
      GoRoute(
        path: '/watch/:id',
        builder: (_, state) =>
            WatchScreen(videoId: state.pathParameters['id']!),
      ),
    ],
    errorBuilder: (_, state) =>
        Scaffold(body: Center(child: Text('Not found: ${state.uri}'))),
  );
});

class _ScaffoldWithNav extends StatelessWidget {
  const _ScaffoldWithNav({required this.child});
  final Widget child;

  static const _tabs = ['/feed', '/downloads', '/settings'];

  int _indexFor(String loc) {
    final i = _tabs.indexWhere((t) => loc.startsWith(t));
    return i < 0 ? 0 : i;
  }

  @override
  Widget build(BuildContext context) {
    final loc = GoRouterState.of(context).uri.toString();
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indexFor(loc),
        onDestinationSelected: (i) => context.go(_tabs[i]),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.download_outlined), label: 'Downloads'),
          NavigationDestination(
              icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }
}
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/app/router.dart`
Expected: `No issues found!`

- [ ] **Step 3: Commit**

```powershell
git add lib/app/router.dart
git commit -m "feat: bottom-nav ShellRoute + watch/search routes"
```

### Task 9.2: Update app.dart branding

**Files:**
- Modify: `lib/app/app.dart`

- [ ] **Step 1: Ensure `title: 'Vistream'` and `seedColor: Colors.red` (already set on this branch). Confirm no WebView imports remain.**

Run: `flutter analyze lib/app/app.dart`
Expected: `No issues found!`

- [ ] **Step 2: Commit (if changed)**

```powershell
git add lib/app/app.dart
git commit -m "chore: confirm app branding"
```

---

## Phase 10 — Full Build & Manual Verification

### Task 10.1: Whole-project analyze + test

- [ ] **Step 1: Analyze everything**

Run: `flutter analyze`
Expected: `No issues found!` (fix any leftover references to deleted browser/adblock/privacy code).

- [ ] **Step 2: Run all unit tests**

Run: `flutter test`
Expected: All pass (resource, video_summary, stream_selector, sponsorblock).

- [ ] **Step 3: Commit any fixes**

```powershell
git add -A
git commit -m "chore: project-wide analyze/test green"
```

### Task 10.2: Manual device verification (checklist)

> Build the debug APK on the user's machine (Gradle loopback works there):
> `flutter run -d <device>`.

- [ ] Feed loads video cards for "Trending"; chips switch category.
- [ ] Search returns results; tapping a card opens Watch.
- [ ] Watch: video **starts in ~1-2s, no ads, no black-screen wait**.
- [ ] Quality sheet lists resolutions; switching keeps position.
- [ ] A video with known sponsors auto-skips (watch the console/seek jump).
- [ ] Download button saves a file; it appears in Downloads.
- [ ] Bottom nav switches Home/Downloads/Settings; Settings persist on restart.

### Task 10.3: Background audio + PiP (final wiring)

**Files:**
- Modify: `android/app/src/main/AndroidManifest.xml` (keep PiP + audio perms — already present on this branch)
- Reuse: `lib/core/platform/pip_helper.dart`, `MainActivity.kt`

- [ ] **Step 1:** Confirm `MainActivity.kt` PiP channel + `supportsPictureInPicture` + `FOREGROUND_SERVICE_MEDIA_PLAYBACK` are still present (carried over from the WebView branch).

- [ ] **Step 2:** In `WatchScreen`, call `PipHelper.setPiPAllowed(true)` in `initState`-equivalent (convert to `ConsumerStatefulWidget` if needed) and `false` on dispose. `media_kit` continues audio in the background when `backgroundAudio` is on.

- [ ] **Step 3:** Manual verify: pressing Home keeps audio playing; PiP shows the player.

- [ ] **Step 4: Commit**

```powershell
git add -A
git commit -m "feat: background audio + PiP for native player"
```

---

## Self-Review Notes

- **Spec coverage:** feed ✓ (Phase 4), search ✓ (Phase 3), watch+player+quality ✓ (Phase 5), SponsorBlock ✓ (Phase 6), downloads ✓ (Phase 8), settings ✓ (Phase 7), routing/nav ✓ (Phase 9), background/PiP ✓ (Phase 10.3), teardown ✓ (Phase 0).
- **Build order caveat:** `WatchViewModel` (Task 5.5) references SponsorBlock + settings providers created in Phases 6–7. Either build Phases 6 and 7 before doing Task 5.5's final `flutter analyze`, or expect the listed import errors until then. The subagent executing should follow phase order 0→1→2→3→4→6→7→5→8→9→10 if it wants every task green at commit time. (Search/Feed don't depend on Watch, so they can precede it.)
- **API names to confirm at first compile:** `manifest.audioOnly.withHighestBitrate()`, `manifest.videoOnly.sortByVideoQuality()`, `manifest.muxed.withHighestBitrate()`, `s.videoResolution.height`, `s.qualityLabel`, `player.setAudioTrack(AudioTrack.uri(...))`. If 3.1.0 / media_kit differ, the analyzer error names the correct symbol — adjust and continue.

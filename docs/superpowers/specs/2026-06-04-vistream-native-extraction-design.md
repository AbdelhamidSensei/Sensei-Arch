# Vistream — Native Extraction Architecture (Design)

**Date:** 2026-06-04
**Branch:** `Vistream-Native` (WebView version preserved on `Vistream`)
**Status:** Approved direction, pending spec review

## Problem

The WebView approach (loading `m.youtube.com` and injecting ad-blocking JS) is
fundamentally fighting YouTube's anti-adblock system. Device logs show:

- `StandardIntegrity / requestExpressIntegrityToken` (Play Integrity) firing
  repeatedly — YouTube's bot/adblock detection.
- The watch page **reloading itself mid-load** after we strip the ad config.
- Tap-to-audio times of **5–12 seconds**.

Every JS counter we add makes YouTube more suspicious, triggering more checks
and delays. This is unwinnable by patching the WebView.

## Goal

Rebuild Vistream as a **native YouTube client** that never loads YouTube's web
player. Extract video/stream data directly and play it in a native Flutter
player. This is the NewPipe / LibreTube model.

**Success criteria:**
- Videos start in ~1–2s (no anti-adblock, no heavy SPA).
- Zero ads — structurally impossible, since YouTube's ad-serving player is
  never loaded.
- No Google tracking (no cookies, no Play Integrity).
- SponsorBlock auto-skip still works, applied to our own player timeline.
- Offline download available (we hold the direct stream URL).

## Architecture

Clean architecture, keeping the existing `core/` foundation (logger, DI,
navigation, base ViewModel). Riverpod for state, GoRouter for nav.

```
lib/
├── core/                         ← KEEP (logger, di, navigation, base)
├── features/
│   ├── feed/                     ← NEW: home feed (trending/recommended)
│   │   ├── data/  domain/  presentation/
│   ├── search/                   ← NEW: search videos
│   │   ├── data/  domain/  presentation/
│   ├── watch/                    ← NEW: native player + video detail
│   │   ├── data/  domain/  presentation/
│   ├── downloads/                ← NEW: offline downloads list + manager
│   └── settings/                 ← ADAPT existing (privacy → playback/quality)
└── core/
    ├── youtube/                  ← NEW: YoutubeExplode wrapper (single client)
    ├── sponsorblock/             ← PORT from WebView version (Dart, not JS)
    └── player/                   ← NEW: player controller abstraction
```

### Layers (per feature)
- **data**: `YoutubeRepository` wrapping `youtube_explode_dart` — returns domain
  models. SponsorBlock fetched via `http`.
- **domain**: plain models (`VideoSummary`, `VideoDetail`, `StreamOption`,
  `SponsorSegment`) + use cases.
- **presentation**: Riverpod ViewModels (`StateNotifier`) + screens.

## Packages

| Package | Purpose |
|---------|---------|
| `youtube_explode_dart: ^3.1.0` | Search, video metadata, channel info, stream URLs |
| `media_kit` (+ `media_kit_video`, `media_kit_libs_video`) | Native player |
| `http` | SponsorBlock API |
| `shared_preferences` | Settings (kept) |
| `path_provider` | Download storage (kept) |
| `flutter_riverpod`, `go_router` | Kept |

**Removed:** `flutter_inappwebview` (no more WebView).

## Key technical decision: player + stream muxing

YouTube serves two kinds of streams:
1. **Muxed** (audio+video in one file) — capped at **360p/720p**.
2. **Adaptive** (separate audio-only + video-only) — up to **1080p/4K**, but the
   two tracks must be combined at playback time.

**Decision: use `media_kit` (libmpv-based).**
- It can play a **video-only stream with a separate audio track** natively
  (`Media` with `--audio-file`), so we get **1080p+** without server-side muxing
  or ffmpeg.
- `video_player` (ExoPlayer) can only play a single URL → would cap us at the
  muxed 360p/720p. Rejected for quality reasons.
- Cost: `media_kit` bundles libmpv (~20MB per ABI). Acceptable for a video app.

**Quality picker** lists the adaptive video streams; audio is auto-paired with
the best audio-only stream.

## Screens (per approved mockup)

1. **Home Feed** — vertical list of `VideoSummary` cards (thumbnail, title,
   channel, duration). Source: trending / search-backed feed. Category chips.
2. **Search** — query field → results list (same card widget).
3. **Watch** — `media_kit` player on top; below: title, stats, action row
   (Download / Like / Share / Save), channel row, **quality picker**, up-next
   list. SponsorBlock segments shown as markers on the seek bar + auto-skip.
4. **Downloads** — list of saved videos, play offline.
5. **Settings** — adapted: SponsorBlock categories, default quality, background
   audio, theme. (Privacy toggles like UA-spoof become irrelevant — removed.)

## Data flow (watch)

```
User taps video
  → WatchViewModel.load(videoId)
  → YoutubeRepository.getVideoDetail(id)      // metadata + stream manifest
  → pick best video-only stream for chosen quality + best audio-only stream
  → PlayerController.open(videoUrl, audioUrl) // media_kit
  → SponsorBlockRepository.getSegments(id)    // parallel
  → ViewModel exposes segments; a ticker auto-seeks past them
```

## SponsorBlock (ported from JS to Dart)

The WebView version fetched `sponsor.ajay.app` in injected JS. Now it's a Dart
`SponsorBlockRepository` (http GET), and skipping is done by watching
`player.stream.position` and seeking past any segment — cleaner and testable.

## Background playback & PiP

- Background audio: `media_kit` keeps playing when backgrounded; add an
  audio-focus + foreground service (or `audio_service`) so the OS doesn't kill
  it. (Decision deferred to plan: evaluate `audio_service` vs. a minimal
  foreground service.)
- PiP: reuse the existing Android `MethodChannel` PiP bridge, but render the
  native player surface (simpler than the WebView case).

## What we keep vs. remove

**Keep:** `core/logger`, `core/di`, `core/navigation`, `core/base`, the PiP
`MethodChannel` + `MainActivity.kt`, GoRouter shell, red theme.

**Remove:** `features/browser/`, `core/adblock/` (JS injection no longer
needed), `core/privacy/` UA-spoof bits (irrelevant without a browser),
`flutter_inappwebview`.

**Port:** SponsorBlock logic (JS → Dart).

## Risks & mitigations

| Risk | Mitigation |
|------|-----------|
| YouTube changes internals → extraction breaks | `youtube_explode_dart` is actively maintained; pin a version, update when needed (same as NewPipe). |
| `media_kit` native size (~20MB/ABI) | Split per-ABI APKs; acceptable for a video app. |
| Throttled stream URLs (slow download) | youtube_explode handles signature/throttling; if needed, request specific itags. |
| No comments/community | Out of scope v1; could add via explode later. |
| Legal/ToS | Same posture as NewPipe/LibreTube; personal-use project. |

## Out of scope (v1)

Comments, login/subscriptions sync, live streams, playlists management,
casting. (All addable later.)

// ═══════════════════════════════════════════════════════════════════
// FILE:     browser_screen.dart
// LAYER:    features / browser / presentation
// PURPOSE:  The main WebView screen that loads YouTube (or any URL)
//           with ad blocking, tracker blocking, background playback,
//           PiP support, and SponsorBlock — all injected at the right
//           lifecycle moments.
//
// KEY FLUTTER CONCEPTS USED HERE:
//
// 1. ConsumerStatefulWidget (from Riverpod):
//    Combines StatefulWidget (has mutable state + lifecycle) with
//    Riverpod's ConsumerWidget (can read providers via `ref`).
//    We need StatefulWidget because we hold mutable state like
//    `_controller` and `_currentVideoId`. We need Consumer because
//    we read `privacySettingsProvider` to decide what to inject.
//
// 2. WidgetsBindingObserver:
//    A mixin that lets us listen to app lifecycle events (paused,
//    resumed, inactive, etc.). We use it to detect when the app is
//    minimized (to inject background playback and PiP scripts).
//
// 3. SystemChrome:
//    Controls system UI elements (status bar, navigation bar).
//    We use edgeToEdge mode for immersive full-screen video.
//
// 4. WillPopScope (deprecated but functional):
//    Intercepts the system back button. We use it to navigate back
//    within the WebView's history instead of popping the Flutter route.
//
// 5. InAppWebView:
//    A WebView plugin that gives us deep control over page loading,
//    JS injection, request interception, and user scripts.
//
// SCRIPT INJECTION TIMING:
//   - initialUserScripts (AT_DOCUMENT_START): earlyBlockScript runs
//     BEFORE any page JS — intercepts fetch/XHR at the earliest moment.
//   - onLoadStop: youtubeAdBlockScript + trackerBlockScript run AFTER
//     the page DOM is ready — sets up CSS hiding and MutationObserver.
//   - onUpdateVisitedHistory: SponsorBlock re-injects when YouTube's
//     SPA navigation changes the video (YouTube doesn't do full reloads).
//
// WHO CREATES ME: GoRouter's /browser route (see router.dart).
// ═══════════════════════════════════════════════════════════════════

import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/core/adblock/ad_js_injector.dart';
import 'package:vistream/core/adblock/request_interceptor.dart';
import 'package:vistream/core/platform/pip_helper.dart';
import 'package:vistream/core/privacy/privacy_manager.dart';
import 'package:vistream/features/browser/di/browser_providers.dart';

/// Immersive full-screen WebView — no browser chrome.
/// YouTube's own UI handles navigation. System back = go back in WebView
/// or exit to home screen.
///
/// ConsumerStatefulWidget = StatefulWidget + Riverpod consumer.
/// We need "stateful" for mutable fields (_controller, _currentVideoId)
/// and lifecycle callbacks (initState, dispose, didChangeAppLifecycleState).
class BrowserScreen extends ConsumerStatefulWidget {
  const BrowserScreen({super.key, required this.initialUrl});

  final String initialUrl;

  @override
  ConsumerState<BrowserScreen> createState() => _BrowserScreenState();
}

/// The `with WidgetsBindingObserver` mixin gives us didChangeAppLifecycleState().
/// We MUST call addObserver(this) in initState and removeObserver(this) in
/// dispose — otherwise the callback won't fire / will leak memory.
class _BrowserScreenState extends ConsumerState<BrowserScreen>
    with WidgetsBindingObserver {
  /// The WebView controller — nullable because it's set asynchronously
  /// in onWebViewCreated. Always null-check before using.
  InAppWebViewController? _controller;

  /// Tracks the current YouTube video ID so we know when the user
  /// navigates to a different video (for SponsorBlock re-injection).
  String? _currentVideoId;

  /// Whether we're currently in Picture-in-Picture mode.
  /// Used to toggle SafeArea padding (PiP needs full-bleed video).
  bool _isInPiP = false;

  @override
  void initState() {
    super.initState();
    // Register this widget as a lifecycle observer so
    // didChangeAppLifecycleState() gets called.
    WidgetsBinding.instance.addObserver(this);
    // SystemChrome controls the system status/navigation bars.
    // edgeToEdge makes our content draw behind them for immersive video.
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  @override
  void dispose() {
    // IMPORTANT: always remove the observer to prevent memory leaks.
    // If we forget, this dead widget keeps receiving lifecycle callbacks.
    WidgetsBinding.instance.removeObserver(this);
    // Tell native side to stop auto-entering PiP when we leave this screen.
    PipHelper.setPiPAllowed(false);
    // Restore system UI bars for other screens (home, settings).
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: SystemUiOverlay.values);
    super.dispose();
  }

  /// Called by Flutter when the app's lifecycle state changes.
  ///
  /// States: resumed (foreground), inactive (transitioning), paused (background),
  /// detached (about to terminate). We care about paused (user pressed Home
  /// or switched apps) and resumed (user came back).
  ///
  /// NOTE: We use ref.read() here, NOT ref.watch(). ref.watch() is only for
  /// build() — using it outside build() causes errors. ref.read() gets the
  /// current value without subscribing to changes.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final settings = ref.read(privacySettingsProvider);

    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _isInPiP = true;

      // Make video fill the entire viewport for PiP
      _controller?.evaluateJavascript(source: _pipEnterJs);

      // ACTIVATE the background-playback override (it's installed but dormant).
      // This flips the flag so visibility-faking + keep-playing kick in.
      if (settings.backgroundPlayback) {
        _controller?.evaluateJavascript(
          source: AdJsInjector.setBackgroundActiveJs(true),
        );
      }
    } else if (state == AppLifecycleState.resumed) {
      _isInPiP = false;
      // Restore normal YouTube layout
      _controller?.evaluateJavascript(source: _pipExitJs);
      // DEACTIVATE the background override so the foreground SPA behaves
      // normally (fast video switching, clean player teardown).
      _controller?.evaluateJavascript(
        source: AdJsInjector.setBackgroundActiveJs(false),
      );
      if (mounted) setState(() {});
    }
  }

  /// JS to make the <video> element fill the entire viewport for PiP.
  /// Hides all YouTube UI so only the video is visible in the mini window.
  static const _pipEnterJs = r'''
(function() {
  // Add a style that forces video to fill the entire page
  let style = document.getElementById('vistream-pip-style');
  if (!style) {
    style = document.createElement('style');
    style.id = 'vistream-pip-style';
    document.head.appendChild(style);
  }
  style.textContent = `
    /* Hide everything except the video */
    body > *:not(.html5-video-player):not(#player):not(ytd-app):not(ytm-app) {
      display: none !important;
    }
    /* YouTube desktop/tablet player */
    #page-manager, #guide, #masthead-container, #secondary,
    ytd-watch-flexy #below, ytd-watch-flexy #related,
    ytd-masthead, #header, #comments, #meta,
    .ytd-watch-flexy #info, .ytd-watch-flexy #description,
    tp-yt-app-header-layout > [slot="header"],
    /* YouTube mobile */
    .mobile-topbar-header, .tab-bar-container,
    ytm-bottom-sheet-layout, ytm-section-list-renderer,
    .single-column-watch-next-results, .watch-below-the-player,
    ytm-item-section-renderer, .slim-video-information-renderer,
    ytm-comments-entry-point-header-renderer, .related-chips-slot-wrapper,
    header.mobile-topbar-header, .ytm-autonav-toggle-button-container,
    /* YouTube Music */
    ytmusic-player-page #tab-renderer, ytmusic-nav-bar,
    /* Common controls to hide in PiP */
    .ytp-chrome-top, .ytp-gradient-top,
    .ytp-chrome-bottom, .ytp-gradient-bottom {
      display: none !important;
    }
    /* Make video fill the whole viewport */
    html, body {
      overflow: hidden !important;
      margin: 0 !important;
      padding: 0 !important;
      background: #000 !important;
    }
    video {
      position: fixed !important;
      top: 0 !important;
      left: 0 !important;
      width: 100vw !important;
      height: 100vh !important;
      object-fit: contain !important;
      z-index: 999999 !important;
      background: #000 !important;
    }
    /* Hide player chrome overlays */
    .html5-video-player {
      position: fixed !important;
      top: 0 !important;
      left: 0 !important;
      width: 100vw !important;
      height: 100vh !important;
      z-index: 999998 !important;
    }
  `;
})();
''';

  /// JS to restore normal YouTube layout when exiting PiP.
  static const _pipExitJs = r'''
(function() {
  const style = document.getElementById('vistream-pip-style');
  if (style) style.textContent = '';
})();
''';

  String? _extractVideoId(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return null;

    if (uri.queryParameters.containsKey('v')) {
      return uri.queryParameters['v'];
    }
    if (uri.host.contains('youtu.be')) {
      return uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
    }
    if (uri.pathSegments.length >= 2 && uri.pathSegments[0] == 'shorts') {
      return uri.pathSegments[1];
    }
    return null;
  }

  Future<void> _injectPageScripts(InAppWebViewController controller) async {
    final settings = ref.read(privacySettingsProvider);

    if (settings.blockAds) {
      await controller.evaluateJavascript(
        source: AdJsInjector.youtubeAdBlockScript,
      );
    }
    if (settings.blockTrackers) {
      await controller.evaluateJavascript(
        source: AdJsInjector.trackerBlockScript,
      );
    }
    // NOTE: backgroundPlaybackScript is NOT re-injected here. It's installed
    // once at document start (and stays dormant). Re-running it every page
    // load was wasteful; the install guard would no-op it anyway.
    if (settings.sponsorBlock && _currentVideoId != null) {
      await controller.evaluateJavascript(
        source: AdJsInjector.sponsorBlockScript(_currentVideoId!),
      );
    }
  }

  Future<void> _injectSponsorBlock(InAppWebViewController controller) async {
    final settings = ref.read(privacySettingsProvider);
    if (settings.sponsorBlock && _currentVideoId != null) {
      await controller.evaluateJavascript(
        source: AdJsInjector.sponsorBlockScript(_currentVideoId!),
      );
    }
  }

  /// Handle system back button press.
  ///
  /// WillPopScope calls this before popping the route. We check if the
  /// WebView has back history — if yes, go back in the WebView (return
  /// false to prevent route pop). If no history, return true to pop
  /// back to the home screen.
  ///
  /// This gives YouTube's SPA navigation a native "back" feel.
  Future<bool> _onWillPop() async {
    final canGoBack = await _controller?.canGoBack() ?? false;
    if (canGoBack) {
      _controller?.goBack();
      return false; // Don't pop the route
    }
    return true; // Pop to home
  }

  @override
  Widget build(BuildContext context) {
    // ref.watch() makes this widget rebuild whenever privacy settings change.
    // This is intentional — if the user changes settings while browsing,
    // the WebView config should update on next load.
    final settings = ref.watch(privacySettingsProvider);

    // WillPopScope is deprecated in favor of PopScope, but still works.
    // It intercepts the system back button before Flutter pops the route.
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        // No AppBar, no bottom bar — pure WebView
        body: SafeArea(
          // In PiP, don't apply safe area — use full window for video
          top: !_isInPiP,
          bottom: !_isInPiP,
          child: InAppWebView(
            initialUrlRequest: URLRequest(url: WebUri(widget.initialUrl)),
            initialSettings: InAppWebViewSettings(
              javaScriptEnabled: true,
              mediaPlaybackRequiresUserGesture: false,
              allowsInlineMediaPlayback: true,
              userAgent: settings.spoofUserAgent
                  ? PrivacyManager.spoofedUserAgent
                  : null,
              thirdPartyCookiesEnabled: false,
              cacheEnabled: true,
              clearCache: settings.clearCookiesOnExit,
              allowBackgroundAudioPlaying: settings.backgroundPlayback,
              disableContextMenu: false,
              supportMultipleWindows: false,
              hardwareAcceleration: true,
              // ── Performance tuning ──
              // Use the HTTP cache normally so YouTube's JS/CSS bundles aren't
              // re-downloaded on every load (huge speedup on repeat visits).
              cacheMode: CacheMode.LOAD_DEFAULT,
              // Keep painting the WebView even when partly offscreen — avoids
              // blank frames during the video transition.
              offscreenPreRaster: true,
            ),
            // initialUserScripts run at DOCUMENT_START — before any page
            // JavaScript executes. This is critical for the early block script
            // because it must monkey-patch fetch/XHR before YouTube's code
            // makes its first API call. UnmodifiableListView is required
            // by the plugin's API (it won't accept a regular List).
            // forMainFrameOnly: true is a PERF fix. Without it, these scripts
            // were injected into EVERY frame — including YouTube's tracking/ad
            // iframes — so the early intercept ran twice (seen as two "Early
            // intercept loaded" logs). The ad data only flows through the main
            // frame's player API, so the main frame is all we need.
            initialUserScripts: UnmodifiableListView([
              if (settings.blockAds)
                UserScript(
                  source: AdJsInjector.earlyBlockScript,
                  injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
                  forMainFrameOnly: true,
                ),
              if (settings.backgroundPlayback)
                UserScript(
                  source: AdJsInjector.backgroundPlaybackScript,
                  injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
                  forMainFrameOnly: true,
                ),
              if (settings.blockTrackers)
                UserScript(
                  source: AdJsInjector.trackerBlockScript,
                  injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
                  forMainFrameOnly: true,
                ),
            ]),
            onWebViewCreated: (controller) {
              _controller = controller;
            },
            onLoadStart: (controller, url) {
              final urlStr = url?.toString() ?? '';
              final vid = _extractVideoId(urlStr);
              if (vid != null && vid != _currentVideoId) {
                _currentVideoId = vid;
              }
            },
            onLoadStop: (controller, url) async {
              final urlStr = url?.toString() ?? '';
              final vid = _extractVideoId(urlStr);
              if (vid != null) _currentVideoId = vid;

              await _injectPageScripts(controller);

              // Allow auto-PiP when on a video page
              final isVideoPage = vid != null ||
                  urlStr.contains('/watch') ||
                  urlStr.contains('/shorts');
              PipHelper.setPiPAllowed(isVideoPage);
            },
            // YouTube is a Single-Page App (SPA) — navigating between videos
            // doesn't trigger a full page reload. onUpdateVisitedHistory fires
            // on SPA navigation, letting us re-inject SponsorBlock for the
            // new video without waiting for a full onLoadStop.
            onUpdateVisitedHistory: (controller, url, isReload) async {
              final urlStr = url?.toString() ?? '';
              final vid = _extractVideoId(urlStr);
              if (vid != null && vid != _currentVideoId) {
                _currentVideoId = vid;
                await _injectSponsorBlock(controller);
              }

              // Update PiP availability based on current page
              final isVideoPage = vid != null ||
                  urlStr.contains('/watch') ||
                  urlStr.contains('/shorts');
              PipHelper.setPiPAllowed(isVideoPage);
            },
            // Called for every navigation request. This is our Dart-side
            // network filter — we can CANCEL requests to ad domains or
            // block Google sign-in pages if the user disabled sign-in.
            shouldOverrideUrlLoading: (controller, action) async {
              final url = action.request.url;
              if (url == null) return NavigationActionPolicy.ALLOW;

              if (!settings.allowSignIn &&
                  (url.host.contains('accounts.google.com') ||
                   url.host.contains('accounts.youtube.com'))) {
                return NavigationActionPolicy.CANCEL;
              }

              if (settings.blockAds && RequestInterceptor.shouldBlock(url)) {
                return NavigationActionPolicy.CANCEL;
              }

              return NavigationActionPolicy.ALLOW;
            },
            onReceivedError: (controller, request, error) {},
          ),
        ),
      ),
    );
  }
}

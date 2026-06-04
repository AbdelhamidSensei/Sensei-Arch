// ═══════════════════════════════════════════════════════════════════
// FILE:     ad_js_injector.dart
// LAYER:    core / adblock
// PURPOSE:  Contains JavaScript code that gets INJECTED into the WebView
//           to block ads, trackers, and enable background playback.
//
// WHY JAVASCRIPT INJECTION?
//   Network-level blocking (ad_domains.dart + request_interceptor.dart)
//   can block requests to ad SERVERS, but YouTube embeds ad data directly
//   in its API responses (e.g., the /youtubei/v1/player response contains
//   ad placement configs alongside the actual video data). The only way
//   to strip that embedded ad data is to intercept it inside the browser
//   using JavaScript.
//
// THREE INJECTION LAYERS (defense-in-depth):
//   1. [earlyBlockScript] — Runs at DOCUMENT_START (before YouTube's JS
//      even loads). Intercepts fetch() and XMLHttpRequest to block ad
//      URLs and strip ad data from YouTube's player API responses.
//      This is the most critical layer — it prevents ads at the source.
//
//   2. [youtubeAdBlockScript] — Runs after page load. Uses CSS to hide
//      ad UI elements, a MutationObserver to detect new ad elements in
//      real-time, and a polling fallback to skip/mute any ads that slip
//      through layer 1.
//
//   3. [trackerBlockScript] — Neuters common tracking APIs (Google
//      Analytics, Facebook Pixel, sendBeacon, tracking pixels) so they
//      do nothing. This is purely for privacy, not ad blocking.
//
// BONUS SCRIPTS:
//   - [backgroundPlaybackScript] — Overrides the Page Visibility API so
//     YouTube thinks the tab is always visible (prevents pause on minimize).
//   - [sponsorBlockScript] — Fetches community-reported sponsor segments
//     from the SponsorBlock API and auto-skips them during playback.
//
// WHO USES ME:
//   BrowserScreen injects these scripts at the right lifecycle moments
//   (document start, page load, SPA navigation).
// ═══════════════════════════════════════════════════════════════════

/// JavaScript injection scripts for YouTube ad removal and privacy.
///
/// Three injection points:
/// 1. [earlyBlockScript] — runs BEFORE page loads via userScripts
/// 2. [youtubeAdBlockScript] — runs on every page load and SPA navigation
/// 3. [trackerBlockScript] — neuters tracking APIs
class AdJsInjector {
  /// Injected at document start (before any YouTube JS runs).
  /// Intercepts ad data at the API response level.
  ///
  /// KEY TECHNIQUE: "Monkey-patching" — we replace the browser's built-in
  /// fetch() and XMLHttpRequest.open() with our own versions that check
  /// every URL before allowing the request. If the URL is ad-related,
  /// we return a fake empty response instead of making the real request.
  ///
  /// The `r'''` syntax is a Dart raw multi-line string — the `r` prevents
  /// Dart from interpreting `$` and `\` as special characters, and `'''`
  /// allows the string to span multiple lines. Perfect for embedding JS.
  static const String earlyBlockScript = r'''
(function() {
  'use strict';

  if (window.__vistream_early) return;
  window.__vistream_early = true;

  const AD_URLS = [
    '/pagead/', '/ptracking', '/api/stats/ads',
    'doubleclick.net', 'googlesyndication.com',
    'googleadservices.com', '/get_midroll_',
    'googleads.g.doubleclick.net', '/ad_break',
    'securepubads', 'adservice.google',
    'play.google.com/log', 'app-measurement.com',
    'firebaselogging', '/api/stats/qoe',
    'google-analytics.com', 'googletagmanager.com',
  ];

  function isAdUrl(url) {
    const s = String(url || '');
    for (let i = 0; i < AD_URLS.length; i++) {
      if (s.includes(AD_URLS[i])) return true;
    }
    return false;
  }

  // ── Strip ad fields from a player-response OBJECT (fast, in-place) ──
  // Works on the parsed object directly. This is called from THREE places:
  // the JSON.parse hook, the ytInitialPlayerResponse setter, and the
  // fetch/XHR string strippers below.
  function stripAdsObject(data) {
    try {
      if (data && typeof data === 'object') {
        if (data.adPlacements) delete data.adPlacements;
        if (data.adSlots) delete data.adSlots;
        if (data.playerAds) delete data.playerAds;
        if (data.adBreakParams) delete data.adBreakParams;
        if (data.adParams) delete data.adParams;
        if (data.adBreakHeartbeatParams) delete data.adBreakHeartbeatParams;
        if (data.playerConfig) {
          if (data.playerConfig.adRequestConfig) delete data.playerConfig.adRequestConfig;
          if (data.playerConfig.adsRequestConfig) delete data.playerConfig.adsRequestConfig;
        }
        if (data.responseContext && data.responseContext.adSignalsInfo) {
          delete data.responseContext.adSignalsInfo;
        }
      }
    } catch(e) {}
    return data;
  }

  function stripAdsFromPlayerResponse(text) {
    try {
      return JSON.stringify(stripAdsObject(JSON.parse(text)));
    } catch(e) {
      return text;
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // THE KEY FIX — hook JSON.parse + ytInitialPlayerResponse
  // ═══════════════════════════════════════════════════════════════
  //
  // The 10-second black screen happens on the FIRST video because its
  // player config (with ad data) is embedded directly in the page HTML
  // as `window.ytInitialPlayerResponse` — it is NOT fetched, so the
  // fetch/XHR interceptors below never see it. The player schedules a
  // pre-roll ad, the ad video is network-blocked, and the player waits
  // ~10s for it to time out before playing the real video.
  //
  // FIX 1: Hook JSON.parse. YouTube parses nearly every player response
  // (embedded AND fetched) through JSON.parse. Stripping ads here is the
  // single most reliable catch-all. This is the same technique used by
  // every major YouTube ad blocker. It's O(1) per call — just a few
  // property checks — so the perf cost is negligible.
  const origJSONParse = JSON.parse;
  JSON.parse = function() {
    const data = origJSONParse.apply(this, arguments);
    // Only touch objects that look like a player/browse response
    if (data && typeof data === 'object' &&
        (data.adPlacements || data.playerAds || data.adSlots ||
         data.streamingData || data.playerConfig)) {
      return stripAdsObject(data);
    }
    return data;
  };

  // FIX 1b: Hook Response.prototype.json — THE critical fix for MOBILE
  // YouTube. The mobile player reads its config via `await response.json()`,
  // which uses the browser's NATIVE JSON parser and completely bypasses the
  // JSON.parse hook above. Without this, the first video on m.youtube.com
  // still schedules a pre-roll ad (the ~4s of VP9 decoder churn + black
  // screen seen in the logs). This catches that path.
  const origResponseJson = Response.prototype.json;
  Response.prototype.json = function() {
    return origResponseJson.apply(this, arguments).then(function(data) {
      if (data && typeof data === 'object' &&
          (data.adPlacements || data.playerAds || data.adSlots ||
           data.streamingData || data.playerConfig)) {
        return stripAdsObject(data);
      }
      return data;
    });
  };

  // FIX 2: Intercept the embedded ytInitialPlayerResponse directly, in
  // case YouTube assigns it as an object literal (bypassing JSON.parse).
  // Object.defineProperty lets us run code whenever YouTube SETS the value.
  let _ytPlayerResponse = undefined;
  try {
    Object.defineProperty(window, 'ytInitialPlayerResponse', {
      configurable: true,
      get: function() { return _ytPlayerResponse; },
      set: function(v) { _ytPlayerResponse = stripAdsObject(v); },
    });
  } catch(e) {}

  // Same for ytInitialData (homepage/search feed ads)
  let _ytInitialData = undefined;
  try {
    Object.defineProperty(window, 'ytInitialData', {
      configurable: true,
      get: function() { return _ytInitialData; },
      set: function(v) {
        try {
          if (v && v.adSlots) delete v.adSlots;
        } catch(e) {}
        _ytInitialData = v;
      },
    });
  } catch(e) {}

  // ── Intercept fetch — ONLY block ad URLs ──
  // We no longer rewrite player/browse responses here. The old approach
  // buffered the ENTIRE response via response.text() before returning it,
  // which ADDED latency to every video load. Now the Response.prototype.json
  // and JSON.parse hooks above strip ads inline with zero buffering, so this
  // interceptor only needs to block outright ad-server requests.
  const origFetch = window.fetch;
  window.fetch = function(input, init) {
    const url = (input instanceof Request) ? input.url : String(input);
    if (isAdUrl(url)) {
      return Promise.resolve(new Response('{}', {
        status: 200, headers: {'content-type':'application/json'}
      }));
    }
    return origFetch.apply(this, arguments);
  };

  // ── Intercept XMLHttpRequest ──
  const origOpen = XMLHttpRequest.prototype.open;
  XMLHttpRequest.prototype.open = function(method, url) {
    const s = String(url || '');
    if (isAdUrl(s)) {
      this.__vistream_blocked = true;
    }
    // Track player requests for response interception
    if (s.includes('/youtubei/v1/player')) {
      this.__vistream_player = true;
    }
    return origOpen.apply(this, arguments);
  };

  const origSend = XMLHttpRequest.prototype.send;
  XMLHttpRequest.prototype.send = function() {
    if (this.__vistream_blocked) {
      Object.defineProperty(this, 'status', { get: () => 200 });
      Object.defineProperty(this, 'responseText', { get: () => '{}' });
      this.dispatchEvent(new Event('load'));
      return;
    }

    if (this.__vistream_player) {
      // Override responseText getter to strip ads from player response
      const xhr = this;
      const origGetter = Object.getOwnPropertyDescriptor(
        XMLHttpRequest.prototype, 'responseText'
      );
      this.addEventListener('load', function() {
        try {
          const raw = origGetter.get.call(xhr);
          const cleaned = stripAdsFromPlayerResponse(raw);
          Object.defineProperty(xhr, 'responseText', { get: () => cleaned });
          Object.defineProperty(xhr, 'response', { get: () => cleaned });
        } catch(e) {}
      }, { once: true });
    }

    return origSend.apply(this, arguments);
  };

  // ── Block Google data collection globally ──
  // Neuter the Google consent/tracking framework
  window.yt = window.yt || {};
  window.yt.config_ = window.yt.config_ || {};
  window.yt.config_.VISITOR_DATA = '';
  window.yt.config_.ID_TOKEN = '';

  console.log('[Vistream] Early ad + data collection intercept loaded');
})();
''';

  /// Main ad-blocking script — hides UI, skips ads instantly, mutes ad audio.
  static const String youtubeAdBlockScript = r'''
(function() {
  'use strict';

  // Prevent duplicate injection
  if (window.__vistream_adblock) return;
  window.__vistream_adblock = true;

  // ── Aggressive CSS hiding — covers YouTube + YouTube Music ──
  const style = document.createElement('style');
  style.id = 'vistream-adblock-css';
  style.textContent = `
    /* === VIDEO AD OVERLAYS === */
    .ad-showing .video-ads,
    .ad-showing .ytp-ad-module,
    .ad-showing .ytp-ad-image-overlay,
    .ytp-ad-overlay-container,
    .ytp-ad-text-overlay,
    .ytp-ad-skip-button-container,
    .ytp-ad-message-container,
    .ytp-ad-player-overlay,
    .ytp-ad-action-interstitial,
    .ytp-ad-action-interstitial-background,
    .ytp-ad-player-overlay-instream-info,
    .ytp-ad-visit-advertiser-button,
    .ytp-ad-survey,
    .ytp-ad-badge,
    .ytp-suggested-action,
    .ytp-ad-overlay-close-button,
    .ytp-ad-overlay-slot,

    /* === FEED / SIDEBAR ADS === */
    ytd-promoted-sparkles-web-renderer,
    ytd-display-ad-renderer,
    ytd-ad-slot-renderer,
    ytd-in-feed-ad-layout-renderer,
    ytd-banner-promo-renderer,
    ytd-statement-banner-renderer,
    ytd-mealbar-promo-renderer,
    ytd-promoted-video-renderer,
    ytd-compact-promoted-video-renderer,
    ytd-promoted-sparkles-text-search-renderer,
    #masthead-ad,
    #player-ads,
    #sponsor-button,
    #offer-module,
    .ytd-rich-item-renderer:has(ytd-ad-slot-renderer),

    /* === MOBILE-SPECIFIC (m.youtube.com) === */
    .ytm-promoted-sparkles-web-renderer,
    .ytm-display-ad-renderer,
    .ad-container,
    .ad-badge,
    .ytp-ad-timed-pie-countdown-container,
    .ytp-ad-persistent-progress-bar-container,
    ytm-promoted-sparkles-web-renderer,
    ytm-companion-ad-renderer,
    .companion-ad-container,
    .ytm-rich-item-renderer:has(.ad-badge),

    /* === YOUTUBE MUSIC ADS === */
    ytmusic-mealbar-promo-renderer,
    ytmusic-statement-banner-renderer,
    .ytmusic-player-bar-ad,
    .ad-showing .ytmusic-player-bar,
    tp-yt-paper-dialog.ytmusic-popup-container,

    /* === POPUPS / PREMIUM UPSELLS === */
    tp-yt-paper-dialog.ytd-popup-container,
    yt-mealbar-promo-renderer,
    ytd-popup-container[aria-label*="Premium"],
    .ytd-merch-shelf-renderer,
    .ytd-engagement-panel-section-list-renderer[target-id="engagement-panel-ads"],
    ytd-engagement-panel-section-list-renderer[target-id="engagement-panel-ads"]
    {
      display: none !important;
      height: 0 !important;
      max-height: 0 !important;
      min-height: 0 !important;
      overflow: hidden !important;
      visibility: hidden !important;
      pointer-events: none !important;
    }

    /* Force hide the ad video layer when ad is showing */
    .ad-showing video {
      opacity: 0 !important;
      height: 0 !important;
    }

    /* Make sure the skip area is always clickable */
    .ytp-ad-skip-button,
    .ytp-ad-skip-button-modern {
      display: block !important;
      visibility: visible !important;
      opacity: 1 !important;
      pointer-events: auto !important;
    }
  `;
  if (!document.getElementById('vistream-adblock-css')) {
    (document.head || document.documentElement).appendChild(style);
  }

  // ── Core ad-skip function — runs aggressively ──
  function nukeAds() {
    const player = document.querySelector('.html5-video-player');
    const video = document.querySelector('video');
    if (!video) return;

    const isAdShowing = player && player.classList.contains('ad-showing');

    if (isAdShowing) {
      // 1. Mute immediately to prevent any ad audio
      video.muted = true;
      video.volume = 0;

      // 2. Try clicking every known skip button variant
      const skipSelectors = [
        '.ytp-ad-skip-button',
        '.ytp-ad-skip-button-modern',
        '.ytp-skip-ad-button',
        'button.ytp-ad-skip-button-modern',
        '.ytp-ad-skip-button-slot button',
        '.ytp-ad-skip-button-container button',
        '[id^="skip-button"]',
        '.videoAdUiSkipButton',
        '.ytp-ad-overlay-close-button',
      ];

      for (const sel of skipSelectors) {
        const btn = document.querySelector(sel);
        if (btn) {
          btn.click();
          return;
        }
      }

      // 3. No skip button — force video to end instantly
      if (video.duration && isFinite(video.duration)) {
        video.currentTime = video.duration;
      }
      video.playbackRate = 16;

      // 4. Try dispatching ended event to trigger YouTube's ad-complete logic
      video.dispatchEvent(new Event('ended'));

      return;
    }

    // Not showing ad — restore audio if we muted it
    if (video.muted && !video.dataset.vistreamUserMuted) {
      video.muted = false;
      video.volume = 1;
    }
  }

  // ── Save user's mute preference so we don't unmute when they chose mute ──
  document.addEventListener('click', function(e) {
    const video = document.querySelector('video');
    if (!video) return;
    const muteBtn = e.target.closest('.ytp-mute-button');
    if (muteBtn) {
      video.dataset.vistreamUserMuted = video.muted ? '' : 'true';
    }
  }, true);

  // ── Mutation observer for instant reaction ──
  const observer = new MutationObserver(function(mutations) {
    for (const m of mutations) {
      if (m.type === 'attributes' && m.attributeName === 'class') {
        const t = m.target;
        if (t.classList && t.classList.contains('ad-showing')) {
          nukeAds();
        }
      }
      for (const node of m.addedNodes) {
        if (node.nodeType !== 1) continue;
        const tag = node.tagName ? node.tagName.toLowerCase() : '';

        // Remove feed/search ads instantly
        if (tag.includes('promoted') || tag.includes('ad-slot') ||
            tag.includes('ad-renderer') || tag.includes('display-ad')) {
          node.remove();
          continue;
        }

        // Check if ad-related class added
        if (node.classList && (
          node.classList.contains('ytp-ad-module') ||
          node.classList.contains('ad-showing') ||
          node.classList.contains('ytp-ad-overlay-container')
        )) {
          nukeAds();
        }
      }
    }
  });

  const target = document.body || document.documentElement;
  observer.observe(target, {
    childList: true,
    subtree: true,
    attributes: true,
    attributeFilter: ['class'],
  });

  // ── High-frequency polling as fallback (100ms) ──
  setInterval(nukeAds, 100);

  // ── Intercept YouTube's ad player state changes ──
  // YouTube uses a custom player API; hook into its state changes
  const checkPlayerAds = setInterval(function() {
    const player = document.getElementById('movie_player') ||
                   document.querySelector('.html5-video-player');
    if (player && player.getAdState) {
      // If ad state is active, force skip
      try {
        const adState = player.getAdState();
        if (adState === 1) { // 1 = ad playing
          if (player.skipAd) player.skipAd();
          nukeAds();
        }
      } catch (e) { /* player API may not be fully loaded */ }
    }
  }, 200);

  console.log('[Vistream] YouTube ad blocker v2 active');
})();
''';

  /// Enables background audio playback by preventing YouTube from
  /// detecting that the page is hidden/backgrounded.
  // Installed ONCE at document start, but stays DORMANT until activated.
  //
  // CRITICAL PERF NOTE: The old version permanently faked document.hidden =
  // false and blocked visibilitychange ALWAYS — even in the foreground. That
  // interfered with YouTube's SPA video-switch teardown: when you tapped a new
  // video, the old player wasn't cleanly released, so the previous audio kept
  // playing for ~4s and stalled the new video's start (visible in logcat as a
  // long idle gap before the real audio stream opened).
  //
  // This version is flag-gated: in the foreground (__vistream_bg_active =
  // false) the real visibility values pass through unchanged and YouTube
  // behaves normally — fast video switching. Only when the app is actually
  // backgrounded (Flutter sets the flag) do we fake visibility + keep playing.
  static const String backgroundPlaybackScript = r'''
(function() {
  'use strict';

  if (window.__vistream_bg_installed) return;
  window.__vistream_bg_installed = true;
  window.__vistream_bg_active = false; // dormant by default

  // Capture the browser's REAL visibility getters to fall back to when not
  // backgrounded.
  const proto = Document.prototype;
  const hiddenDesc = Object.getOwnPropertyDescriptor(proto, 'hidden');
  const visDesc = Object.getOwnPropertyDescriptor(proto, 'visibilityState');

  if (hiddenDesc && hiddenDesc.get) {
    Object.defineProperty(document, 'hidden', {
      configurable: true,
      get: function() {
        return window.__vistream_bg_active ? false : hiddenDesc.get.call(this);
      },
    });
  }
  if (visDesc && visDesc.get) {
    Object.defineProperty(document, 'visibilityState', {
      configurable: true,
      get: function() {
        return window.__vistream_bg_active ? 'visible' : visDesc.get.call(this);
      },
    });
  }

  // Block visibilitychange ONLY while backgrounded (foreground SPA untouched).
  document.addEventListener('visibilitychange', function(e) {
    if (window.__vistream_bg_active) e.stopImmediatePropagation();
  }, true);

  // Block window blur ONLY while backgrounded (YouTube Music pauses on blur).
  window.addEventListener('blur', function(e) {
    if (window.__vistream_bg_active) e.stopImmediatePropagation();
  }, true);

  // If the video pauses while backgrounded, resume it.
  document.addEventListener('pause', function(e) {
    if (window.__vistream_bg_active && e.target &&
        e.target.tagName === 'VIDEO') {
      e.target.play().catch(function() {});
    }
  }, true);

  console.log('[Vistream] Background playback installed (dormant)');
})();
''';

  /// Toggles the background-active flag. Called by Flutter on lifecycle change.
  /// [active] = true when minimized, false when foregrounded.
  static String setBackgroundActiveJs(bool active) =>
      'window.__vistream_bg_active = $active;'
      '${active ? "document.querySelector('video')?.play().catch(function(){});" : ""}';

  /// Tracker-blocking script that neuters common tracking APIs.
  static const String trackerBlockScript = r'''
(function() {
  'use strict';

  if (window.__vistream_tracker) return;
  window.__vistream_tracker = true;

  // Neuter Google Analytics
  window.ga = function() {};
  window.ga.l = Date.now();
  window.ga.q = [];
  window.gtag = function() {};
  window.dataLayer = [];

  // Neuter Facebook pixel
  window.fbq = function() {};
  window._fbq = function() {};

  // Block navigator.sendBeacon for tracking pings
  const origBeacon = navigator.sendBeacon;
  navigator.sendBeacon = function(url) {
    const s = String(url || '');
    if (s.includes('google-analytics') || s.includes('doubleclick') ||
        s.includes('facebook') || s.includes('/log_event') ||
        s.includes('/api/stats') || s.includes('firebaselogging') ||
        s.includes('app-measurement') || s.includes('play.google.com/log')) {
      return true;
    }
    return origBeacon.apply(navigator, arguments);
  };

  // Block tracking via Image pixel
  const origImage = window.Image;
  window.Image = function() {
    const img = new origImage();
    const origSet = Object.getOwnPropertyDescriptor(HTMLImageElement.prototype, 'src').set;
    Object.defineProperty(img, 'src', {
      set: function(val) {
        const s = String(val || '');
        if (s.includes('google-analytics') || s.includes('doubleclick') ||
            s.includes('facebook.net') || s.includes('/pagead/') ||
            s.includes('googlesyndication')) {
          return;
        }
        origSet.call(img, val);
      },
      get: function() { return img.getAttribute('src') || ''; },
    });
    return img;
  };
  window.Image.prototype = origImage.prototype;

  console.log('[Vistream] Tracker blocker active');
})();
''';

  /// SponsorBlock integration — fetches sponsor segments from the
  /// SponsorBlock API and auto-skips them during playback.
  ///
  /// [videoId] is extracted from the URL by the Dart side.
  ///
  /// NOTE: This method is a regular (non-raw) string using `'''` — that's
  /// why we can use `$videoId` for Dart string interpolation. The JS code
  /// gets the actual video ID baked in at injection time.
  static String sponsorBlockScript(String videoId) => '''
(function() {
  'use strict';

  // Clean up any previous SponsorBlock instance
  if (window.__vistream_sb_interval) {
    clearInterval(window.__vistream_sb_interval);
  }
  window.__vistream_sb_segments = null;

  const VIDEO_ID = '$videoId';
  if (!VIDEO_ID) return;

  // Fetch segments from SponsorBlock API
  fetch('https://sponsor.ajay.app/api/skipSegments?videoID=' + VIDEO_ID + '&categories=["sponsor","selfpromo","interaction","intro","outro","music_offtopic"]')
    .then(function(r) { return r.ok ? r.json() : []; })
    .then(function(segments) {
      if (!segments || !segments.length) {
        console.log('[Vistream] SponsorBlock: no segments for ' + VIDEO_ID);
        return;
      }
      window.__vistream_sb_segments = segments;
      console.log('[Vistream] SponsorBlock: loaded ' + segments.length + ' segments');

      // Show a toast notification
      showSkipToast('SponsorBlock: ' + segments.length + ' sponsor segments detected');

      // Monitor playback position
      window.__vistream_sb_interval = setInterval(function() {
        const video = document.querySelector('video');
        if (!video || !window.__vistream_sb_segments) return;

        const t = video.currentTime;
        for (const seg of window.__vistream_sb_segments) {
          const start = seg.segment[0];
          const end = seg.segment[1];
          // If we're inside a sponsor segment, skip to end
          if (t >= start && t < end - 0.5) {
            video.currentTime = end;
            showSkipToast('Skipped ' + seg.category + ' (' +
              Math.round(end - start) + 's)');
            break;
          }
        }
      }, 500);
    })
    .catch(function(e) {
      console.log('[Vistream] SponsorBlock fetch error: ' + e);
    });

  function showSkipToast(msg) {
    // Remove existing toast
    const existing = document.getElementById('vistream-sb-toast');
    if (existing) existing.remove();

    const toast = document.createElement('div');
    toast.id = 'vistream-sb-toast';
    toast.textContent = msg;
    toast.style.cssText = 'position:fixed;bottom:80px;left:50%;transform:translateX(-50%);' +
      'background:rgba(0,0,0,0.85);color:#fff;padding:8px 16px;border-radius:20px;' +
      'font-size:13px;z-index:99999;pointer-events:none;transition:opacity 0.3s;' +
      'font-family:sans-serif;';
    document.body.appendChild(toast);
    setTimeout(function() {
      toast.style.opacity = '0';
      setTimeout(function() { toast.remove(); }, 300);
    }, 3000);
  }
})();
''';
}

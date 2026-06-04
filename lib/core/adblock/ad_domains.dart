// ═══════════════════════════════════════════════════════════════════
// FILE:     ad_domains.dart
// LAYER:    core / adblock
// PURPOSE:  Maintains the blocklists used to block ads and trackers
//           at the NETWORK level (before any content reaches the WebView).
//
// HOW IT WORKS:
//   Ad blocking has two main strategies:
//   1. DOMAIN blocking — if a request goes to a known ad server (like
//      "doubleclick.net"), block the entire request. This is what
//      [kBlockedDomains] handles.
//   2. URL PATTERN blocking — some ad requests go to legitimate domains
//      (like youtube.com) but use specific URL paths for ads (like
//      "/pagead/"). [kBlockedUrlPatterns] catches these with regex.
//
// WHY SEPARATE FROM JS INJECTION?
//   JS injection (see ad_js_injector.dart) removes ads AFTER the page
//   loads. Domain blocking here prevents the ad content from ever being
//   downloaded — saving bandwidth and being faster. We use BOTH layers
//   for defense-in-depth: if one misses an ad, the other catches it.
//
// WHO USES ME:
//   RequestInterceptor.shouldBlock() checks these lists for every
//   network request the WebView makes.
// ═══════════════════════════════════════════════════════════════════

/// Known ad and tracking domains to block at the network level.
///
/// Each entry is a domain suffix. The interceptor checks if the request's
/// host equals or ends with `.<domain>` — so "doubleclick.net" also
/// blocks "ad.doubleclick.net", "www.doubleclick.net", etc.
const List<String> kBlockedDomains = [
  // ── Google Ads (core) ──
  'googlesyndication.com',
  'googleadservices.com',
  'googleads.g.doubleclick.net',
  'doubleclick.net',
  'adservice.google.com',
  'pagead2.googlesyndication.com',
  'tpc.googlesyndication.com',
  'ad.doubleclick.net',
  'ads.google.com',
  'ade.googlesyndication.com',
  'www.googleadservices.com',

  // ── YouTube ad infrastructure ──
  'youtubei.googleapis.com', // only blocked for ad-specific paths (see patterns)
  'yt.moatads.com',
  'youtube.cleverads.vn',
  'www.youtube.com/api/stats/ads',
  'www.youtube.com/pagead',
  'www.youtube.com/ptracking',

  // ── Generic ad networks ──
  'adnxs.com',
  'adsrvr.org',
  'adform.net',
  'serving-sys.com',
  'moatads.com',
  'amazon-adsystem.com',
  'criteo.com',
  'criteo.net',
  'outbrain.com',
  'taboola.com',
  'rubiconproject.com',
  'pubmatic.com',
  'openx.net',
  'casalemedia.com',
  'lijit.com',
  'sharethrough.com',
  'bidswitch.net',
  'adcolony.com',
  'unity3d.com',
  'vungle.com',
  'applovin.com',
  'mopub.com',
  'inmobi.com',

  // ── Tracking / Analytics ──
  'google-analytics.com',
  'googletagmanager.com',
  'googletagservices.com',
  'www.google-analytics.com',
  'ssl.google-analytics.com',
  'facebook.net',
  'connect.facebook.net',
  'analytics.twitter.com',
  'bat.bing.com',
  'hotjar.com',
  'mixpanel.com',
  'segment.io',
  'segment.com',
  'amplitude.com',
  'newrelic.com',
  'sentry.io',
  'branchmetrics.io',
  'app-measurement.com',
  'firebaselogging-pa.googleapis.com',
  'play.google.com/log',

  // ── Fingerprinting / Beacons ──
  'sb.scorecardresearch.com',
  'pixel.quantserve.com',
  'b.scorecardresearch.com',
  'scorecardresearch.com',
  'chartbeat.com',
  'optimizely.com',
  'quantserve.com',
  'mediamath.com',
];

/// URL patterns (regular expressions) that indicate ad or tracking content.
///
/// Unlike domain blocking above, these match ANYWHERE in the full URL string.
/// This catches ad requests on otherwise-legitimate domains. For example,
/// YouTube serves ads from youtube.com itself — we can't block the whole
/// domain, but we CAN block specific ad-related URL paths like "/pagead/".
///
/// The `r` prefix means "raw string" in Dart — backslashes are literal,
/// which is essential for regex patterns (e.g., `r'\.com'` means the
/// literal regex `\.com`, not an escape sequence).
const List<String> kBlockedUrlPatterns = [
  // ── YouTube ad endpoints ──
  r'/pagead/',
  r'/ptracking',
  r'/api/stats/ads',
  r'/api/stats/qoe.*adformat',
  r'get_video_info.*ad_type',
  r'/generate_204',
  r'&ad_type=',
  r'&adurl=',

  // ── YouTube ad video streams ──
  r'googlevideo\.com/videoplayback.*&oad',
  r'googlevideo\.com/videoplayback.*ctier=L',
  r'googlevideo\.com/videoplayback.*aitags=',
  r'googlevideo\.com.*&adformat=',
  r'googlevideo\.com.*&advideo',

  // ── YouTube ad metadata ──
  r'youtube\.com/get_midroll_',
  r'youtube\.com/api/stats/watchtime.*adformat',
  r'youtube\.com.*&ad_logging_flag=',
  r'youtube\.com.*ad_flags=',
  r'youtube\.com/youtubei/v1/player/ad_break',
  r'youtube\.com/youtubei/v1/log_event',

  // ── YouTube Music ads ──
  r'music\.youtube\.com/youtubei/v1/player.*adPlacements',
  r'music\.youtube\.com.*pagead',

  // ── Generic ad scripts ──
  r'/doubleclick\.js',
  r'/ads\.js',
  r'/ad_status\.js',
  r'/adsense',
  r'securepubads',
  r'partner\.googleadservices',
];

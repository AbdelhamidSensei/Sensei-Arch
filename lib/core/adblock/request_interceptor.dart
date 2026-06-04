// ═══════════════════════════════════════════════════════════════════
// FILE:     request_interceptor.dart
// LAYER:    core / adblock
// PURPOSE:  The Dart-side network filter. Decides whether each HTTP
//           request from the WebView should be allowed or blocked.
//
// HOW IT FITS IN:
//   The WebView's `shouldOverrideUrlLoading` callback passes every
//   navigation/resource URL through `shouldBlock()`. If it returns
//   true, the WebView cancels the request before it ever leaves the
//   device — no bandwidth wasted, no ad content loaded.
//
// WHY TWO MATCHING STRATEGIES?
//   - Domain matching is fast (simple string comparison) and catches
//     requests to dedicated ad servers (e.g., doubleclick.net).
//   - Regex pattern matching is slower but catches ad requests on
//     legitimate domains (e.g., youtube.com/pagead/).
//   Together they cover both cases.
//
// WHO CREATES ME: No one — all methods are static (utility class).
// WHO USES ME: BrowserScreen's shouldOverrideUrlLoading callback.
// ═══════════════════════════════════════════════════════════════════

import 'package:vistream/core/adblock/ad_domains.dart';

/// Determines whether a network request should be blocked based on
/// domain blocklists and URL pattern matching.
class RequestInterceptor {
  /// Pre-compiled RegExp patterns from [kBlockedUrlPatterns].
  ///
  /// WHY pre-compile? RegExp compilation is expensive. By using `static final`,
  /// we compile each pattern ONCE when the class is first accessed, then reuse
  /// the compiled patterns for every URL check. Without this, we'd recompile
  /// 20+ regex patterns for every single network request — very wasteful.
  static final List<RegExp> _compiledPatterns =
      kBlockedUrlPatterns.map((p) => RegExp(p)).toList();

  /// Returns `true` if the [url] should be blocked.
  ///
  /// Checks two layers:
  /// 1. Domain match against [kBlockedDomains] — fast string comparison
  /// 2. URL pattern match against [kBlockedUrlPatterns] — regex for paths
  static bool shouldBlock(Uri url) {
    final host = url.host;
    final fullUrl = url.toString();

    // Layer 1: Domain blocking.
    // We check both exact match (host == domain) and subdomain match
    // (host.endsWith('.$domain')). The dot prefix prevents false positives:
    // "notdoubleclick.net" won't match "doubleclick.net" because we require
    // the dot separator.
    for (final domain in kBlockedDomains) {
      if (host == domain || host.endsWith('.$domain')) {
        return true;
      }
    }

    // Layer 2: URL pattern blocking.
    // These regex patterns match against the FULL URL string, catching
    // ad-specific paths on otherwise-allowed domains.
    for (final pattern in _compiledPatterns) {
      if (pattern.hasMatch(fullUrl)) {
        return true;
      }
    }

    return false;
  }
}

// ═══════════════════════════════════════════════════════════════════
// FILE:     newsletters_api.dart
// LAYER:    data/remote (API)
// PURPOSE:  HTTP endpoints for the newsletters feature.
//
// PLAIN ENGLISH:
//   Returns mock newsletter data after a 400ms delay. Dio is injected
//   but unused — when real backends arrive, swap the body and the rest
//   of the stack is unaffected.
//
// WHO CREATES ME:
//   Riverpod provider in newsletters_providers.dart.
//
// WHO USES ME:
//   NewslettersRepositoryImpl calls these to fetch remote data.
// ═══════════════════════════════════════════════════════════════════

import 'package:dio/dio.dart';

import 'package:sensei/features/newsletters/data/remote/dto/newsletter_dto.dart';
import 'package:sensei/features/newsletters/data/remote/mock/mock_newsletters.dart';

/// API for the newsletters endpoints.
class NewslettersApi {
  // Dio is injected to match production shape — unused during prototype.
  NewslettersApi({required this.dio});
  final Dio dio;

  /// GET /newsletters — fetches paginated newsletters.
  ///
  /// TODO(backend): replace with `final r = await dio.get('/newsletters', ...);`
  Future<List<NewsletterDto>> getNewsletters({
    int page = 1,
    int limit = 20,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return MockNewsletters.all
        .skip((page - 1) * limit)
        .take(limit)
        .toList();
  }

  /// GET /newsletters/{id} — fetches a single newsletter.
  Future<NewsletterDto> getNewsletterById(int id) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return MockNewsletters.all.firstWhere((n) => n.id == id);
  }
}

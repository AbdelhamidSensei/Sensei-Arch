// ═══════════════════════════════════════════════════════════════════
// FILE:     get_newsletters_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Fetches the paginated list of newsletters.
//
// WHO CREATES ME:
//   Riverpod provider in newsletters_providers.dart.
//
// WHO USES ME:
//   NewslettersListViewModel calls this.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/newsletters/domain/model/newsletter.dart';
import 'package:sensei/features/newsletters/domain/repository/newsletters_repository.dart';

/// Fetches paginated newsletters.
class GetNewslettersUseCase {
  GetNewslettersUseCase({
    required NewslettersRepository repository,
    required AppLogger logger,
  })  : _repository = repository,
        _logger = logger;

  final NewslettersRepository _repository;
  final AppLogger _logger;

  Stream<Resource<List<Newsletter>>> call({int page = 1, int limit = 20}) {
    _logger.d('GetNewslettersUseCase invoked (page=$page)', useCase: 'GetNewslettersUseCase');
    return _repository.getNewsletters(page: page, limit: limit);
  }
}

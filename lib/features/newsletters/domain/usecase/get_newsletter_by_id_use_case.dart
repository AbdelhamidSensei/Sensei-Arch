// ═══════════════════════════════════════════════════════════════════
// FILE:     get_newsletter_by_id_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Fetches a single newsletter by ID.
//
// WHO CREATES ME:
//   Riverpod provider in newsletters_providers.dart.
//
// WHO USES ME:
//   NewsletterDetailViewModel calls this.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/newsletters/domain/model/newsletter.dart';
import 'package:sensei/features/newsletters/domain/repository/newsletters_repository.dart';

/// Fetches a single newsletter by ID.
class GetNewsletterByIdUseCase {
  GetNewsletterByIdUseCase({
    required NewslettersRepository repository,
    required AppLogger logger,
  })  : _repository = repository,
        _logger = logger;

  final NewslettersRepository _repository;
  final AppLogger _logger;

  Stream<Resource<Newsletter>> call(int id) {
    _logger.d('GetNewsletterByIdUseCase invoked (id=$id)', useCase: 'GetNewsletterByIdUseCase');
    return _repository.getNewsletterById(id);
  }
}

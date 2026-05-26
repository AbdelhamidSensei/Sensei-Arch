// ═══════════════════════════════════════════════════════════════════
// FILE:     get_top_performers_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Fetches the list of top performers.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/recognition/domain/model/top_performer.dart';
import 'package:sensei/features/recognition/domain/repository/recognition_repository.dart';

/// Fetches top performers.
class GetTopPerformersUseCase {
  GetTopPerformersUseCase({
    required RecognitionRepository repository,
    required AppLogger logger,
  })  : _repository = repository,
        _logger = logger;

  final RecognitionRepository _repository;
  final AppLogger _logger;

  Stream<Resource<List<TopPerformer>>> call() {
    _logger.d('GetTopPerformersUseCase invoked', useCase: 'GetTopPerformersUseCase');
    return _repository.getTopPerformers();
  }
}

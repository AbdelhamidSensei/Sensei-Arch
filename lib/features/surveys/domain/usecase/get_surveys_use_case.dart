// ═══════════════════════════════════════════════════════════════════
// FILE:     get_surveys_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Fetches the list of surveys with completion status.
//
// WHO CREATES ME:
//   Riverpod provider in surveys_providers.dart.
//
// WHO USES ME:
//   SurveysListViewModel calls this.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/surveys/domain/model/survey.dart';
import 'package:sensei/features/surveys/domain/repository/surveys_repository.dart';

/// Fetches all available surveys.
class GetSurveysUseCase {
  GetSurveysUseCase({
    required SurveysRepository repository,
    required AppLogger logger,
  })  : _repository = repository,
        _logger = logger;

  final SurveysRepository _repository;
  final AppLogger _logger;

  Stream<Resource<List<Survey>>> call() {
    _logger.d('GetSurveysUseCase invoked', useCase: 'GetSurveysUseCase');
    return _repository.getSurveys();
  }
}

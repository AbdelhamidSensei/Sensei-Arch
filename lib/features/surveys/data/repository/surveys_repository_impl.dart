// ═══════════════════════════════════════════════════════════════════
// FILE:     surveys_repository_impl.dart
// LAYER:    data (repository implementation)
// PURPOSE:  Combines remote survey definitions with local response state.
//
// PLAIN ENGLISH:
//   Fetches the survey list from the (mock) API, then checks local
//   Drift storage to see which surveys the user has already completed.
//   Merges the two and emits domain models. Responses are written
//   directly to Drift.
//
// WHO CREATES ME:
//   Riverpod provider in surveys_providers.dart.
//
// WHO USES ME:
//   Use cases call via the SurveysRepository interface.
// ═══════════════════════════════════════════════════════════════════

import 'package:dio/dio.dart';
import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/network/api_result.dart';
import 'package:sensei/core/network/error_mapper.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/surveys/data/local/dao/surveys_dao.dart';
import 'package:sensei/features/surveys/data/mapper/survey_dto_mapper.dart';
import 'package:sensei/features/surveys/data/remote/api/surveys_api.dart';
import 'package:sensei/features/surveys/data/remote/dto/survey_dto.dart';
import 'package:sensei/features/surveys/domain/model/survey.dart';
import 'package:sensei/features/surveys/domain/repository/surveys_repository.dart';

/// Repository implementation that combines remote surveys + local responses.
class SurveysRepositoryImpl implements SurveysRepository {
  SurveysRepositoryImpl({
    required SurveysApi api,
    required SurveysDao dao,
    required AppLogger logger,
  })  : _api = api,
        _dao = dao,
        _logger = logger;

  static const _kName = 'SurveysRepositoryImpl';
  final SurveysApi _api;
  final SurveysDao _dao;
  final AppLogger _logger;

  @override
  Stream<Resource<List<Survey>>> getSurveys() async* {
    _logger.d('getSurveys() — emitting loading', repository: _kName);
    yield Resource.loading();

    final apiResult = await _safeApiCall(() => _api.getAll());

    switch (apiResult) {
      case ApiSuccess<List<SurveyDto>>(:final data):
        _logger.d(
          'getSurveys() — network success (${data.length})',
          repository: _kName,
        );

        // Check which surveys have local responses (i.e. are completed).
        final completedIds = await _dao.getCompletedSurveyIds();
        _logger.d(
          'getSurveys() — $completedIds completed locally',
          repository: _kName,
        );

        final surveys = data.toDomain().map((survey) {
          if (completedIds.contains(survey.id)) {
            return survey.copyWith(isCompleted: true);
          }
          return survey;
        }).toList();

        yield Resource.success(surveys);

      case ApiHttpError<List<SurveyDto>>():
      case ApiNetworkError<List<SurveyDto>>():
      case ApiUnknownError<List<SurveyDto>>():
        final domainError = ErrorMapper.toDomain(apiResult);
        _logger.e('getSurveys() — error: $domainError', repository: _kName);
        yield Resource.error(domainError);
    }
  }

  @override
  Future<void> submitResponse({
    required int surveyId,
    required int questionId,
    required String value,
  }) async {
    _logger.d(
      'submitResponse(survey=$surveyId, q=$questionId)',
      repository: _kName,
    );
    await _dao.insertResponse(
      SurveyResponsesTableCompanion(
        surveyId: Value(surveyId),
        questionId: Value(questionId),
        responseValue: Value(value),
        submittedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<void> markSurveyCompleted(int surveyId) async {
    // Completion is inferred from having responses. This is a semantic
    // no-op but exists for explicit call-site intent.
    _logger.d(
      'markSurveyCompleted($surveyId) — no-op, inferred from responses',
      repository: _kName,
    );
  }

  Future<ApiResult<T>> _safeApiCall<T>(Future<T> Function() block) async {
    try {
      final data = await block();
      return ApiSuccess(data);
    } on DioException catch (e) {
      return switch (e.type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout ||
        DioExceptionType.connectionError =>
          ApiNetworkError(message: e.message),
        DioExceptionType.badResponse => ApiHttpError(
            statusCode: e.response?.statusCode ?? 0,
            message: e.response?.statusMessage,
          ),
        _ => ApiUnknownError(error: e),
      };
    } catch (e) {
      return ApiUnknownError(error: e);
    }
  }
}

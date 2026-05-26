// ═══════════════════════════════════════════════════════════════════
// FILE:     surveys_api.dart
// LAYER:    data/remote (API)
// PURPOSE:  HTTP endpoints for the surveys feature.
//
// PLAIN ENGLISH:
//   Returns mock survey data after a 400ms delay. Dio is injected
//   but unused — when real backends arrive, swap the body and the
//   rest of the stack is unaffected.
//
// WHO CREATES ME:
//   Riverpod provider in surveys_providers.dart.
//
// WHO USES ME:
//   SurveysRepositoryImpl calls these to fetch remote data.
// ═══════════════════════════════════════════════════════════════════

import 'package:dio/dio.dart';

import 'package:sensei/features/surveys/data/remote/dto/survey_dto.dart';
import 'package:sensei/features/surveys/data/remote/mock/mock_surveys.dart';

/// API for the surveys endpoints.
class SurveysApi {
  // Dio is injected to match production shape — unused during prototype.
  SurveysApi({required this.dio});
  final Dio dio;

  /// GET /surveys — fetches all available surveys.
  ///
  /// TODO(backend): replace with `final r = await dio.get('/surveys', ...);`
  Future<List<SurveyDto>> getAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return MockSurveys.all;
  }
}

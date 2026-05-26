// ═══════════════════════════════════════════════════════════════════
// FILE:     recognition_api.dart
// LAYER:    data/remote (API)
// PURPOSE:  HTTP endpoints for the recognition feature.
//
// WHO USES ME:
//   RecognitionRepositoryImpl calls these to fetch remote data.
// ═══════════════════════════════════════════════════════════════════

import 'package:dio/dio.dart';

import 'package:sensei/features/recognition/data/remote/dto/top_performer_dto.dart';
import 'package:sensei/features/recognition/data/remote/mock/mock_recognition.dart';

/// API for the recognition endpoints.
class RecognitionApi {
  RecognitionApi({required this.dio});
  final Dio dio;

  /// GET /recognition/top-performers — fetches top performers.
  ///
  /// TODO(backend): replace with `final r = await dio.get('/recognition/top-performers');`
  Future<List<TopPerformerDto>> getTopPerformers() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return MockRecognition.all;
  }
}

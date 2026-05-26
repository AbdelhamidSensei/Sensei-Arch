// ═══════════════════════════════════════════════════════════════════
// FILE:     recognition_repository_impl.dart
// LAYER:    data (repository implementation)
// PURPOSE:  Mixed repository — remote top performers + local shout-outs.
//
// WHO CREATES ME:
//   Riverpod provider in recognition_providers.dart.
//
// WHO USES ME:
//   Use cases call via the RecognitionRepository interface.
// ═══════════════════════════════════════════════════════════════════

import 'package:dio/dio.dart';
import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/network/api_result.dart';
import 'package:sensei/core/network/error_mapper.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/recognition/data/local/dao/recognition_dao.dart';
import 'package:sensei/features/recognition/data/mapper/recognition_entity_mapper.dart';
import 'package:sensei/features/recognition/data/mapper/top_performer_dto_mapper.dart';
import 'package:sensei/features/recognition/data/remote/api/recognition_api.dart';
import 'package:sensei/features/recognition/data/remote/dto/top_performer_dto.dart';
import 'package:sensei/features/recognition/domain/model/shout_out.dart';
import 'package:sensei/features/recognition/domain/model/top_performer.dart';
import 'package:sensei/features/recognition/domain/repository/recognition_repository.dart';

/// Mixed repository for recognition — remote + local data.
class RecognitionRepositoryImpl implements RecognitionRepository {
  RecognitionRepositoryImpl({
    required RecognitionApi api,
    required RecognitionDao dao,
    required AppLogger logger,
  })  : _api = api,
        _dao = dao,
        _logger = logger;

  static const _kName = 'RecognitionRepositoryImpl';
  final RecognitionApi _api;
  final RecognitionDao _dao;
  final AppLogger _logger;

  @override
  Stream<Resource<List<TopPerformer>>> getTopPerformers() async* {
    _logger.d('getTopPerformers() — loading', repository: _kName);
    yield Resource.loading();

    // Cache first
    try {
      final cached = await _dao.watchTopPerformers().first;
      if (cached.isNotEmpty) {
        _logger.d('getTopPerformers() — cache hit (${cached.length})', repository: _kName);
        yield Resource.success(cached.toDomain());
      }
    } catch (e) {
      _logger.w('getTopPerformers() — cache read failed', repository: _kName, error: e);
    }

    // Network
    final apiResult = await _safeApiCall(() => _api.getTopPerformers());

    switch (apiResult) {
      case ApiSuccess<List<TopPerformerDto>>(:final data):
        _logger.d('getTopPerformers() — network success (${data.length})', repository: _kName);
        try {
          final companions = data.toDomain().map((p) => p.toEntity()).toList();
          await _dao.upsertAllPerformers(companions);
        } catch (e) {
          _logger.w('getTopPerformers() — cache write failed', repository: _kName, error: e);
        }
        yield Resource.success(data.toDomain());

      case ApiHttpError<List<TopPerformerDto>>():
      case ApiNetworkError<List<TopPerformerDto>>():
      case ApiUnknownError<List<TopPerformerDto>>():
        final domainError = ErrorMapper.toDomain(apiResult);
        _logger.e('getTopPerformers() — error', repository: _kName);
        yield Resource.error(domainError);
    }
  }

  @override
  Stream<List<ShoutOut>> watchShoutOuts() {
    return _dao.watchShoutOuts().map((rows) => rows.toDomain());
  }

  @override
  Future<void> sendShoutOut({
    required int toEmployeeId,
    required String toName,
    required String message,
  }) async {
    _logger.d('sendShoutOut(to=$toName)', repository: _kName);
    final companion = ShoutOutsTableCompanion(
      fromName: const Value('Ahmed Hassan'),
      toEmployeeId: Value(toEmployeeId),
      toName: Value(toName),
      message: Value(message),
      sentAt: Value(DateTime.now()),
    );
    await _dao.insertShoutOut(companion);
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

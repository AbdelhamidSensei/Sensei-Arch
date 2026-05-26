// ═══════════════════════════════════════════════════════════════════
// FILE:     newsletters_repository_impl.dart
// LAYER:    data (repository implementation)
// PURPOSE:  NetworkBoundResource for newsletters — cache-first + network.
//
// PLAIN ENGLISH:
//   Same pattern as UsersRepositoryImpl: emit loading, try cache,
//   fetch from API, save to cache, emit fresh data or error.
//
// WHO CREATES ME:
//   Riverpod provider in newsletters_providers.dart.
//
// WHO USES ME:
//   Use cases call via the NewslettersRepository interface.
// ═══════════════════════════════════════════════════════════════════

import 'package:dio/dio.dart';

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/network/api_result.dart';
import 'package:sensei/core/network/error_mapper.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/newsletters/data/local/dao/newsletters_dao.dart';
import 'package:sensei/features/newsletters/data/mapper/newsletter_dto_mapper.dart';
import 'package:sensei/features/newsletters/data/mapper/newsletter_entity_mapper.dart';
import 'package:sensei/features/newsletters/data/remote/api/newsletters_api.dart';
import 'package:sensei/features/newsletters/data/remote/dto/newsletter_dto.dart';
import 'package:sensei/features/newsletters/domain/model/newsletter.dart';
import 'package:sensei/features/newsletters/domain/repository/newsletters_repository.dart';

/// NetworkBoundResource implementation for newsletters.
class NewslettersRepositoryImpl implements NewslettersRepository {
  NewslettersRepositoryImpl({
    required NewslettersApi api,
    required NewslettersDao dao,
    required AppLogger logger,
  })  : _api = api,
        _dao = dao,
        _logger = logger;

  static const _kName = 'NewslettersRepositoryImpl';
  final NewslettersApi _api;
  final NewslettersDao _dao;
  final AppLogger _logger;

  @override
  Stream<Resource<List<Newsletter>>> getNewsletters({
    int page = 1,
    int limit = 20,
  }) async* {
    _logger.d('getNewsletters() — emitting loading', repository: _kName);
    yield Resource.loading();

    // Cache first
    try {
      final cached = await _dao.watchAll().first;
      if (cached.isNotEmpty) {
        _logger.d('getNewsletters() — cache hit (${cached.length})', repository: _kName);
        yield Resource.success(cached.toDomain());
      }
    } catch (e) {
      _logger.w('getNewsletters() — cache read failed', repository: _kName, error: e);
    }

    // Network
    final apiResult = await _safeApiCall(
      () => _api.getNewsletters(page: page, limit: limit),
    );

    switch (apiResult) {
      case ApiSuccess<List<NewsletterDto>>(:final data):
        _logger.d('getNewsletters() — network success (${data.length})', repository: _kName);
        try {
          final companions = data.toDomain().map((n) => n.toEntity()).toList();
          await _dao.upsertAll(companions);
        } catch (e) {
          _logger.w('getNewsletters() — cache write failed', repository: _kName, error: e);
        }
        yield Resource.success(data.toDomain());

      case ApiHttpError<List<NewsletterDto>>():
      case ApiNetworkError<List<NewsletterDto>>():
      case ApiUnknownError<List<NewsletterDto>>():
        final domainError = ErrorMapper.toDomain(apiResult);
        _logger.e('getNewsletters() — error: $domainError', repository: _kName);
        yield Resource.error(domainError);
    }
  }

  @override
  Stream<Resource<Newsletter>> getNewsletterById(int id) async* {
    _logger.d('getNewsletterById($id) — loading', repository: _kName);
    yield Resource.loading();

    try {
      final cached = await _dao.getById(id);
      if (cached != null) {
        _logger.d('getNewsletterById($id) — cache hit', repository: _kName);
        yield Resource.success(cached.toDomain());
      }
    } catch (e) {
      _logger.w('getNewsletterById($id) — cache failed', repository: _kName, error: e);
    }

    final apiResult = await _safeApiCall(() => _api.getNewsletterById(id));

    switch (apiResult) {
      case ApiSuccess<NewsletterDto>(:final data):
        _logger.d('getNewsletterById($id) — network success', repository: _kName);
        try {
          await _dao.upsertAll([data.toDomain().toEntity()]);
        } catch (e) {
          _logger.w('getNewsletterById($id) — cache write failed', repository: _kName, error: e);
        }
        yield Resource.success(data.toDomain());

      case ApiHttpError<NewsletterDto>():
      case ApiNetworkError<NewsletterDto>():
      case ApiUnknownError<NewsletterDto>():
        final domainError = ErrorMapper.toDomain(apiResult);
        _logger.e('getNewsletterById($id) — error', repository: _kName);
        yield Resource.error(domainError);
    }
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

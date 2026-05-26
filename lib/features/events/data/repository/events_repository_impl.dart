// ═══════════════════════════════════════════════════════════════════
// FILE:     events_repository_impl.dart
// LAYER:    data (repository implementation)
// PURPOSE:  NetworkBoundResource for events — cache-first + network.
//
// PLAIN ENGLISH:
//   Same pattern as NewslettersRepositoryImpl: emit loading, try cache,
//   fetch from API, save to cache, emit fresh data or error.
//   RSVP toggle writes directly to Drift.
//
// WHO CREATES ME:
//   Riverpod provider in events_providers.dart.
//
// WHO USES ME:
//   Use cases call via the EventsRepository interface.
// ═══════════════════════════════════════════════════════════════════

import 'package:dio/dio.dart';

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/network/api_result.dart';
import 'package:sensei/core/network/error_mapper.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/events/data/local/dao/events_dao.dart';
import 'package:sensei/features/events/data/mapper/event_dto_mapper.dart';
import 'package:sensei/features/events/data/mapper/event_entity_mapper.dart';
import 'package:sensei/features/events/data/remote/api/events_api.dart';
import 'package:sensei/features/events/data/remote/dto/event_dto.dart';
import 'package:sensei/features/events/domain/model/event.dart';
import 'package:sensei/features/events/domain/repository/events_repository.dart';

/// NetworkBoundResource implementation for events.
class EventsRepositoryImpl implements EventsRepository {
  EventsRepositoryImpl({
    required EventsApi api,
    required EventsDao dao,
    required AppLogger logger,
  })  : _api = api,
        _dao = dao,
        _logger = logger;

  static const _kName = 'EventsRepositoryImpl';
  final EventsApi _api;
  final EventsDao _dao;
  final AppLogger _logger;

  @override
  Stream<Resource<List<Event>>> getEvents({
    int page = 1,
    int limit = 20,
  }) async* {
    _logger.d('getEvents() — emitting loading', repository: _kName);
    yield Resource.loading();

    // Cache first
    try {
      final cached = await _dao.watchAll().first;
      if (cached.isNotEmpty) {
        _logger.d('getEvents() — cache hit (${cached.length})', repository: _kName);
        yield Resource.success(cached.toDomain());
      }
    } catch (e) {
      _logger.w('getEvents() — cache read failed', repository: _kName, error: e);
    }

    // Network
    final apiResult = await _safeApiCall(
      () => _api.getEvents(page: page, limit: limit),
    );

    switch (apiResult) {
      case ApiSuccess<List<EventDto>>(:final data):
        _logger.d('getEvents() — network success (${data.length})', repository: _kName);
        try {
          final companions = data.toDomain().map((e) => e.toEntity()).toList();
          await _dao.upsertAll(companions);
        } catch (e) {
          _logger.w('getEvents() — cache write failed', repository: _kName, error: e);
        }
        yield Resource.success(data.toDomain());

      case ApiHttpError<List<EventDto>>():
      case ApiNetworkError<List<EventDto>>():
      case ApiUnknownError<List<EventDto>>():
        final domainError = ErrorMapper.toDomain(apiResult);
        _logger.e('getEvents() — error: $domainError', repository: _kName);
        yield Resource.error(domainError);
    }
  }

  @override
  Stream<Resource<Event>> getEventById(int id) async* {
    _logger.d('getEventById($id) — loading', repository: _kName);
    yield Resource.loading();

    try {
      final cached = await _dao.getById(id);
      if (cached != null) {
        _logger.d('getEventById($id) — cache hit', repository: _kName);
        yield Resource.success(cached.toDomain());
      }
    } catch (e) {
      _logger.w('getEventById($id) — cache failed', repository: _kName, error: e);
    }

    final apiResult = await _safeApiCall(() => _api.getEventById(id));

    switch (apiResult) {
      case ApiSuccess<EventDto>(:final data):
        _logger.d('getEventById($id) — network success', repository: _kName);
        try {
          await _dao.upsertAll([data.toDomain().toEntity()]);
        } catch (e) {
          _logger.w('getEventById($id) — cache write failed', repository: _kName, error: e);
        }
        yield Resource.success(data.toDomain());

      case ApiHttpError<EventDto>():
      case ApiNetworkError<EventDto>():
      case ApiUnknownError<EventDto>():
        final domainError = ErrorMapper.toDomain(apiResult);
        _logger.e('getEventById($id) — error', repository: _kName);
        yield Resource.error(domainError);
    }
  }

  @override
  Future<void> toggleRsvp(int id, {required bool isRsvpd}) async {
    _logger.d('toggleRsvp($id, isRsvpd=$isRsvpd)', repository: _kName);
    await _dao.toggleRsvp(id, isRsvpd: isRsvpd);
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

// ═══════════════════════════════════════════════════════════════════
// FILE:     branches_repository_impl.dart
// LAYER:    data (repository implementation)
// PURPOSE:  NetworkBoundResource for branches — cache-first + network.
//
// WHO CREATES ME:
//   Riverpod provider in branches_providers.dart.
//
// WHO USES ME:
//   Use cases call via the BranchesRepository interface.
// ═══════════════════════════════════════════════════════════════════

import 'package:dio/dio.dart';

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/network/api_result.dart';
import 'package:sensei/core/network/error_mapper.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/branches/data/local/dao/branches_dao.dart';
import 'package:sensei/features/branches/data/mapper/branch_dto_mapper.dart';
import 'package:sensei/features/branches/data/mapper/branch_entity_mapper.dart';
import 'package:sensei/features/branches/data/remote/api/branches_api.dart';
import 'package:sensei/features/branches/data/remote/dto/branch_dto.dart';
import 'package:sensei/features/branches/domain/model/branch.dart';
import 'package:sensei/features/branches/domain/repository/branches_repository.dart';

/// NetworkBoundResource implementation for branches.
class BranchesRepositoryImpl implements BranchesRepository {
  BranchesRepositoryImpl({
    required BranchesApi api,
    required BranchesDao dao,
    required AppLogger logger,
  })  : _api = api,
        _dao = dao,
        _logger = logger;

  static const _kName = 'BranchesRepositoryImpl';
  final BranchesApi _api;
  final BranchesDao _dao;
  final AppLogger _logger;

  @override
  Stream<Resource<List<Branch>>> getBranches() async* {
    _logger.d('getBranches() — emitting loading', repository: _kName);
    yield Resource.loading();

    // Cache first
    try {
      final cached = await _dao.watchAll().first;
      if (cached.isNotEmpty) {
        _logger.d('getBranches() — cache hit (${cached.length})', repository: _kName);
        yield Resource.success(cached.toDomain());
      }
    } catch (e) {
      _logger.w('getBranches() — cache read failed', repository: _kName, error: e);
    }

    // Network
    final apiResult = await _safeApiCall(() => _api.getBranches());

    switch (apiResult) {
      case ApiSuccess<List<BranchDto>>(:final data):
        _logger.d('getBranches() — network success (${data.length})', repository: _kName);
        try {
          final companions = data.toDomain().map((b) => b.toEntity()).toList();
          await _dao.upsertAll(companions);
        } catch (e) {
          _logger.w('getBranches() — cache write failed', repository: _kName, error: e);
        }
        yield Resource.success(data.toDomain());

      case ApiHttpError<List<BranchDto>>():
      case ApiNetworkError<List<BranchDto>>():
      case ApiUnknownError<List<BranchDto>>():
        final domainError = ErrorMapper.toDomain(apiResult);
        _logger.e('getBranches() — error: $domainError', repository: _kName);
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

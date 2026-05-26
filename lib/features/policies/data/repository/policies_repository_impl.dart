import 'package:dio/dio.dart';

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/network/api_result.dart';
import 'package:sensei/core/network/error_mapper.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/policies/data/local/dao/policies_dao.dart';
import 'package:sensei/features/policies/data/mapper/policy_dto_mapper.dart';
import 'package:sensei/features/policies/data/mapper/policy_entity_mapper.dart';
import 'package:sensei/features/policies/data/remote/api/policies_api.dart';
import 'package:sensei/features/policies/data/remote/dto/policy_dto.dart';
import 'package:sensei/features/policies/domain/model/policy.dart';
import 'package:sensei/features/policies/domain/repository/policies_repository.dart';

class PoliciesRepositoryImpl implements PoliciesRepository {
  PoliciesRepositoryImpl({required PoliciesApi api, required PoliciesDao dao, required AppLogger logger})
      : _api = api, _dao = dao, _logger = logger;

  static const _kName = 'PoliciesRepositoryImpl';
  final PoliciesApi _api;
  final PoliciesDao _dao;
  final AppLogger _logger;

  @override
  Stream<Resource<List<Policy>>> getPolicies() async* {
    yield Resource.loading();
    try {
      final cached = await _dao.watchAll().first;
      if (cached.isNotEmpty) yield Resource.success(cached.toDomain());
    } catch (e) { _logger.w('cache read failed', repository: _kName, error: e); }

    final result = await _safeApiCall(() => _api.getPolicies());
    switch (result) {
      case ApiSuccess<List<PolicyDto>>(:final data):
        try { await _dao.upsertAll(data.toDomain().map((p) => p.toEntity()).toList()); } catch (_) {}
        yield Resource.success(data.toDomain());
      case ApiHttpError<List<PolicyDto>>(): case ApiNetworkError<List<PolicyDto>>(): case ApiUnknownError<List<PolicyDto>>():
        yield Resource.error(ErrorMapper.toDomain(result));
    }
  }

  @override
  Stream<Resource<Policy>> getPolicyById(int id) async* {
    yield Resource.loading();
    try {
      final cached = await _dao.getById(id);
      if (cached != null) yield Resource.success(cached.toDomain());
    } catch (_) {}

    final result = await _safeApiCall(() => _api.getPolicyById(id));
    switch (result) {
      case ApiSuccess<PolicyDto>(:final data):
        try { await _dao.upsertAll([data.toDomain().toEntity()]); } catch (_) {}
        yield Resource.success(data.toDomain());
      case ApiHttpError<PolicyDto>(): case ApiNetworkError<PolicyDto>(): case ApiUnknownError<PolicyDto>():
        yield Resource.error(ErrorMapper.toDomain(result));
    }
  }

  Future<ApiResult<T>> _safeApiCall<T>(Future<T> Function() block) async {
    try { return ApiSuccess(await block()); }
    on DioException catch (e) {
      return switch (e.type) {
        DioExceptionType.connectionTimeout || DioExceptionType.sendTimeout || DioExceptionType.receiveTimeout || DioExceptionType.connectionError => ApiNetworkError(message: e.message),
        DioExceptionType.badResponse => ApiHttpError(statusCode: e.response?.statusCode ?? 0, message: e.response?.statusMessage),
        _ => ApiUnknownError(error: e),
      };
    } catch (e) { return ApiUnknownError(error: e); }
  }
}

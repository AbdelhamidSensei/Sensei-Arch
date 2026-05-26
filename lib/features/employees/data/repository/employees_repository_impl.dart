// ═══════════════════════════════════════════════════════════════════
// FILE:     employees_repository_impl.dart
// LAYER:    data (repository implementation)
// PURPOSE:  NetworkBoundResource for employees — cache-first + network.
//
// WHO USES ME:
//   Use cases call via the EmployeesRepository interface.
// ═══════════════════════════════════════════════════════════════════

import 'package:dio/dio.dart';

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/network/api_result.dart';
import 'package:sensei/core/network/error_mapper.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/employees/data/local/dao/employees_dao.dart';
import 'package:sensei/features/employees/data/mapper/employee_dto_mapper.dart';
import 'package:sensei/features/employees/data/mapper/employee_entity_mapper.dart';
import 'package:sensei/features/employees/data/remote/api/employees_api.dart';
import 'package:sensei/features/employees/data/remote/dto/employee_dto.dart';
import 'package:sensei/features/employees/domain/model/employee.dart';
import 'package:sensei/features/employees/domain/repository/employees_repository.dart';

/// NetworkBoundResource implementation for employees.
class EmployeesRepositoryImpl implements EmployeesRepository {
  EmployeesRepositoryImpl({
    required EmployeesApi api,
    required EmployeesDao dao,
    required AppLogger logger,
  })  : _api = api,
        _dao = dao,
        _logger = logger;

  static const _kName = 'EmployeesRepositoryImpl';
  final EmployeesApi _api;
  final EmployeesDao _dao;
  final AppLogger _logger;

  @override
  Stream<Resource<List<Employee>>> getEmployees() async* {
    _logger.d('getEmployees() — emitting loading', repository: _kName);
    yield Resource.loading();

    try {
      final cached = await _dao.watchAll().first;
      if (cached.isNotEmpty) {
        _logger.d('getEmployees() — cache hit (${cached.length})', repository: _kName);
        yield Resource.success(cached.toDomain());
      }
    } catch (e) {
      _logger.w('getEmployees() — cache read failed', repository: _kName, error: e);
    }

    final apiResult = await _safeApiCall(() => _api.getEmployees());

    switch (apiResult) {
      case ApiSuccess<List<EmployeeDto>>(:final data):
        _logger.d('getEmployees() — network success (${data.length})', repository: _kName);
        try {
          final companions = data.toDomain().map((e) => e.toEntity()).toList();
          await _dao.upsertAll(companions);
        } catch (e) {
          _logger.w('getEmployees() — cache write failed', repository: _kName, error: e);
        }
        yield Resource.success(data.toDomain());

      case ApiHttpError<List<EmployeeDto>>():
      case ApiNetworkError<List<EmployeeDto>>():
      case ApiUnknownError<List<EmployeeDto>>():
        final domainError = ErrorMapper.toDomain(apiResult);
        _logger.e('getEmployees() — error: $domainError', repository: _kName);
        yield Resource.error(domainError);
    }
  }

  @override
  Stream<Resource<Employee>> getEmployeeById(int id) async* {
    _logger.d('getEmployeeById($id) — loading', repository: _kName);
    yield Resource.loading();

    try {
      final cached = await _dao.getById(id);
      if (cached != null) {
        _logger.d('getEmployeeById($id) — cache hit', repository: _kName);
        yield Resource.success(cached.toDomain());
      }
    } catch (e) {
      _logger.w('getEmployeeById($id) — cache failed', repository: _kName, error: e);
    }

    final apiResult = await _safeApiCall(() => _api.getEmployeeById(id));

    switch (apiResult) {
      case ApiSuccess<EmployeeDto>(:final data):
        _logger.d('getEmployeeById($id) — network success', repository: _kName);
        try {
          await _dao.upsertAll([data.toDomain().toEntity()]);
        } catch (e) {
          _logger.w('getEmployeeById($id) — cache write failed', repository: _kName, error: e);
        }
        yield Resource.success(data.toDomain());

      case ApiHttpError<EmployeeDto>():
      case ApiNetworkError<EmployeeDto>():
      case ApiUnknownError<EmployeeDto>():
        final domainError = ErrorMapper.toDomain(apiResult);
        _logger.e('getEmployeeById($id) — error', repository: _kName);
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

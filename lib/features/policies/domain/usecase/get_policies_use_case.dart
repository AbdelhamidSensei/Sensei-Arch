import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/policies/domain/model/policy.dart';
import 'package:sensei/features/policies/domain/repository/policies_repository.dart';

class GetPoliciesUseCase {
  GetPoliciesUseCase({required PoliciesRepository repository, required AppLogger logger})
      : _repository = repository, _logger = logger;
  final PoliciesRepository _repository;
  final AppLogger _logger;

  Stream<Resource<List<Policy>>> call() {
    _logger.d('GetPoliciesUseCase invoked', useCase: 'GetPoliciesUseCase');
    return _repository.getPolicies();
  }
}

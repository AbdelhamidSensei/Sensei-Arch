import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/policies/domain/model/policy.dart';
import 'package:sensei/features/policies/domain/repository/policies_repository.dart';

class GetPolicyByIdUseCase {
  GetPolicyByIdUseCase({required PoliciesRepository repository, required AppLogger logger})
      : _repository = repository, _logger = logger;
  final PoliciesRepository _repository;
  final AppLogger _logger;

  Stream<Resource<Policy>> call(int id) {
    _logger.d('GetPolicyByIdUseCase invoked (id=$id)', useCase: 'GetPolicyByIdUseCase');
    return _repository.getPolicyById(id);
  }
}

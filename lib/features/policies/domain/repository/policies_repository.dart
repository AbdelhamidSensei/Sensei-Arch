import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/policies/domain/model/policy.dart';

abstract class PoliciesRepository {
  Stream<Resource<List<Policy>>> getPolicies();
  Stream<Resource<Policy>> getPolicyById(int id);
}

import 'package:dio/dio.dart';

import 'package:sensei/features/policies/data/remote/dto/policy_dto.dart';
import 'package:sensei/features/policies/data/remote/mock/mock_policies.dart';

/// API for the policies endpoints.
class PoliciesApi {
  PoliciesApi({required this.dio});
  final Dio dio;

  Future<List<PolicyDto>> getPolicies() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return MockPolicies.all;
  }

  Future<PolicyDto> getPolicyById(int id) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return MockPolicies.all.firstWhere((p) => p.id == id);
  }
}

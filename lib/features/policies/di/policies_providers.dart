import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/features/policies/data/local/dao/policies_dao.dart';
import 'package:sensei/features/policies/data/remote/api/policies_api.dart';
import 'package:sensei/features/policies/data/repository/policies_repository_impl.dart';
import 'package:sensei/features/policies/domain/repository/policies_repository.dart';
import 'package:sensei/features/policies/domain/usecase/get_policies_use_case.dart';
import 'package:sensei/features/policies/domain/usecase/get_policy_by_id_use_case.dart';
import 'package:sensei/features/policies/presentation/list/policies_list_ui_state.dart';
import 'package:sensei/features/policies/presentation/list/policies_list_view_model.dart';
import 'package:sensei/features/policies/presentation/detail/policy_detail_ui_state.dart';
import 'package:sensei/features/policies/presentation/detail/policy_detail_view_model.dart';

final policiesDaoProvider = Provider<PoliciesDao>((ref) => PoliciesDao(ref.watch(appDatabaseProvider)));
final policiesApiProvider = Provider<PoliciesApi>((ref) => PoliciesApi(dio: ref.watch(dioProvider)));

final policiesRepositoryProvider = Provider<PoliciesRepository>((ref) => PoliciesRepositoryImpl(
  api: ref.watch(policiesApiProvider), dao: ref.watch(policiesDaoProvider), logger: ref.watch(appLoggerProvider),
));

final getPoliciesUseCaseProvider = Provider<GetPoliciesUseCase>((ref) => GetPoliciesUseCase(
  repository: ref.watch(policiesRepositoryProvider), logger: ref.watch(appLoggerProvider),
));

final getPolicyByIdUseCaseProvider = Provider<GetPolicyByIdUseCase>((ref) => GetPolicyByIdUseCase(
  repository: ref.watch(policiesRepositoryProvider), logger: ref.watch(appLoggerProvider),
));

final policiesListViewModelProvider = StateNotifierProvider.autoDispose<PoliciesListViewModel, PoliciesListUiState>(
  (ref) => PoliciesListViewModel(getPoliciesUseCase: ref.watch(getPoliciesUseCaseProvider), logger: ref.watch(appLoggerProvider)),
);

final policyDetailViewModelProvider = StateNotifierProvider.autoDispose.family<PolicyDetailViewModel, PolicyDetailUiState, int>(
  (ref, id) => PolicyDetailViewModel(policyId: id, getPolicyByIdUseCase: ref.watch(getPolicyByIdUseCaseProvider), logger: ref.watch(appLoggerProvider)),
);

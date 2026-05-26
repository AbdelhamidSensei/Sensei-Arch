import 'dart:async';
import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/domain/domain_error_messages.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/policies/domain/usecase/get_policy_by_id_use_case.dart';
import 'package:sensei/features/policies/presentation/detail/policy_detail_ui_state.dart';

class PolicyDetailViewModel extends BaseViewModel<PolicyDetailUiState> {
  PolicyDetailViewModel({required int policyId, required GetPolicyByIdUseCase getPolicyByIdUseCase, required AppLogger logger})
      : _id = policyId, _useCase = getPolicyByIdUseCase, super(const PolicyDetailUiState(), logger: logger) { _load(); }

  final int _id;
  final GetPolicyByIdUseCase _useCase;
  StreamSubscription<Resource<dynamic>>? _sub;

  void _load() {
    _sub?.cancel();
    _sub = _useCase.call(_id).listen((r) {
      switch (r) {
        case ResourceLoading(): emit(state.copyWith(isLoading: true), reason: 'Loading');
        case ResourceSuccess(data: final p): emit(state.copyWith(isLoading: false, policy: p), reason: 'Loaded');
        case ResourceError(error: final e): emit(state.copyWith(isLoading: false, errorMessage: DomainErrorMessages.messageFor(e)), reason: 'Error');
      }
    });
  }

  @override
  void dispose() { _sub?.cancel(); super.dispose(); }
}

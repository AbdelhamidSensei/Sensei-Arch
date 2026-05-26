import 'dart:async';
import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/domain/domain_error_messages.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/policies/domain/usecase/get_policies_use_case.dart';
import 'package:sensei/features/policies/presentation/list/policies_list_ui_state.dart';

class PoliciesListViewModel extends BaseViewModel<PoliciesListUiState> {
  PoliciesListViewModel({required GetPoliciesUseCase getPoliciesUseCase, required AppLogger logger})
      : _useCase = getPoliciesUseCase, super(const PoliciesListUiState(), logger: logger) { _load(); }

  final GetPoliciesUseCase _useCase;
  StreamSubscription<Resource<List<dynamic>>>? _sub;

  void _load() {
    _sub?.cancel();
    _sub = _useCase.call().listen((r) {
      switch (r) {
        case ResourceLoading(): emit(state.copyWith(isLoading: true, errorMessage: null), reason: 'Loading');
        case ResourceSuccess(data: final items): emit(state.copyWith(isLoading: false, items: items, errorMessage: null), reason: 'Loaded');
        case ResourceError(error: final e): emit(state.copyWith(isLoading: false, errorMessage: DomainErrorMessages.messageFor(e)), reason: 'Error');
      }
    });
  }

  void refresh() => _load();

  @override
  void dispose() { _sub?.cancel(); super.dispose(); }
}

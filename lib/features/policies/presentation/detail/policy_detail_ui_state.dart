import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sensei/features/policies/domain/model/policy.dart';

part 'policy_detail_ui_state.freezed.dart';

@freezed
class PolicyDetailUiState with _$PolicyDetailUiState {
  const factory PolicyDetailUiState({
    @Default(false) bool isLoading,
    Policy? policy,
    String? errorMessage,
  }) = _PolicyDetailUiState;
}

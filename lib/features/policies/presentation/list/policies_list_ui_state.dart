import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sensei/features/policies/domain/model/policy.dart';

part 'policies_list_ui_state.freezed.dart';

@freezed
class PoliciesListUiState with _$PoliciesListUiState {
  const factory PoliciesListUiState({
    @Default(false) bool isLoading,
    @Default(<Policy>[]) List<Policy> items,
    String? errorMessage,
  }) = _PoliciesListUiState;
}

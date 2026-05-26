import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:sensei/features/branches/domain/model/branch.dart';

part 'branches_list_ui_state.freezed.dart';

/// UI state for the branches list screen.
@freezed
class BranchesListUiState with _$BranchesListUiState {
  const factory BranchesListUiState({
    @Default(false) bool isLoading,
    @Default(<Branch>[]) List<Branch> items,
    String? errorMessage,
  }) = _BranchesListUiState;
}

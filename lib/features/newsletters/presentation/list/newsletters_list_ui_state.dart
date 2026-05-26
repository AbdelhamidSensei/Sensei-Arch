import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:sensei/features/newsletters/domain/model/newsletter.dart';

part 'newsletters_list_ui_state.freezed.dart';

/// UI state for the newsletters list screen.
@freezed
class NewslettersListUiState with _$NewslettersListUiState {
  const factory NewslettersListUiState({
    @Default(false) bool isLoading,
    @Default(<Newsletter>[]) List<Newsletter> items,
    String? errorMessage,
    @Default(false) bool isRefreshing,
  }) = _NewslettersListUiState;
}

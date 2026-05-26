import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:sensei/features/newsletters/domain/model/newsletter.dart';

part 'newsletter_detail_ui_state.freezed.dart';

/// UI state for the newsletter detail screen.
@freezed
class NewsletterDetailUiState with _$NewsletterDetailUiState {
  const factory NewsletterDetailUiState({
    @Default(false) bool isLoading,
    Newsletter? newsletter,
    String? errorMessage,
  }) = _NewsletterDetailUiState;
}

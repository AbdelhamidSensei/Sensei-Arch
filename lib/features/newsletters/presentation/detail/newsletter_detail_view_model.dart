import 'dart:async';

import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/domain/domain_error_messages.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/newsletters/domain/usecase/get_newsletter_by_id_use_case.dart';
import 'package:sensei/features/newsletters/presentation/detail/newsletter_detail_ui_state.dart';

/// ViewModel for the newsletter detail screen.
class NewsletterDetailViewModel extends BaseViewModel<NewsletterDetailUiState> {
  NewsletterDetailViewModel({
    required int newsletterId,
    required GetNewsletterByIdUseCase getNewsletterByIdUseCase,
    required AppLogger logger,
  })  : _newsletterId = newsletterId,
        _getNewsletterByIdUseCase = getNewsletterByIdUseCase,
        super(const NewsletterDetailUiState(), logger: logger) {
    _load();
  }

  final int _newsletterId;
  final GetNewsletterByIdUseCase _getNewsletterByIdUseCase;
  StreamSubscription<Resource<dynamic>>? _subscription;

  void _load() {
    logger.d('load newsletter $_newsletterId', viewModel: 'NewsletterDetailViewModel');
    _subscription?.cancel();

    _subscription = _getNewsletterByIdUseCase.call(_newsletterId).listen(
      (resource) {
        switch (resource) {
          case ResourceLoading():
            emit(state.copyWith(isLoading: true, errorMessage: null), reason: 'Loading');
          case ResourceSuccess(data: final newsletter):
            emit(state.copyWith(isLoading: false, newsletter: newsletter), reason: 'Loaded');
          case ResourceError(error: final e):
            emit(
              state.copyWith(isLoading: false, errorMessage: DomainErrorMessages.messageFor(e)),
              reason: 'Error',
            );
        }
      },
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

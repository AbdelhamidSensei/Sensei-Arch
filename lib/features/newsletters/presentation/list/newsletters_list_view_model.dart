import 'dart:async';

import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/domain/domain_error_messages.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/newsletters/domain/usecase/get_newsletters_use_case.dart';
import 'package:sensei/features/newsletters/presentation/list/newsletters_list_ui_state.dart';

/// ViewModel for the newsletters list screen.
class NewslettersListViewModel extends BaseViewModel<NewslettersListUiState> {
  NewslettersListViewModel({
    required GetNewslettersUseCase getNewslettersUseCase,
    required AppLogger logger,
  })  : _getNewslettersUseCase = getNewslettersUseCase,
        super(const NewslettersListUiState(), logger: logger) {
    loadNewsletters();
  }

  final GetNewslettersUseCase _getNewslettersUseCase;
  StreamSubscription<Resource<List<dynamic>>>? _subscription;

  void loadNewsletters() {
    logger.d('loadNewsletters()', viewModel: 'NewslettersListViewModel');
    _subscription?.cancel();

    _subscription = _getNewslettersUseCase.call().listen(
      (resource) {
        switch (resource) {
          case ResourceLoading():
            emit(
              state.copyWith(isLoading: true, errorMessage: null),
              reason: 'Loading started',
            );
          case ResourceSuccess(data: final items):
            emit(
              state.copyWith(isLoading: false, items: items, errorMessage: null),
              reason: 'Newsletters loaded (${items.length})',
            );
          case ResourceError(error: final domainError):
            emit(
              state.copyWith(
                isLoading: false,
                errorMessage: DomainErrorMessages.messageFor(domainError),
              ),
              reason: 'Error',
            );
        }
      },
    );
  }

  void refresh() {
    logger.d('refresh()', viewModel: 'NewslettersListViewModel');
    loadNewsletters();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

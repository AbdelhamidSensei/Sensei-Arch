// ═══════════════════════════════════════════════════════════════════
// FILE:     surveys_list_view_model.dart
// LAYER:    presentation (ViewModel)
// PURPOSE:  Drives the surveys list screen state.
//
// PLAIN ENGLISH:
//   Subscribes to the GetSurveysUseCase stream and emits UI state
//   changes. Handles loading, success, and error exactly like the
//   newsletters list ViewModel.
//
// WHO CREATES ME:
//   Riverpod provider in surveys_providers.dart.
//
// WHO USES ME:
//   SurveysListScreen watches this.
// ═══════════════════════════════════════════════════════════════════

import 'dart:async';

import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/domain/domain_error_messages.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/surveys/domain/usecase/get_surveys_use_case.dart';
import 'package:sensei/features/surveys/presentation/list/surveys_list_ui_state.dart';

/// ViewModel for the surveys list screen.
class SurveysListViewModel extends BaseViewModel<SurveysListUiState> {
  SurveysListViewModel({
    required GetSurveysUseCase getSurveysUseCase,
    required AppLogger logger,
  })  : _getSurveysUseCase = getSurveysUseCase,
        super(const SurveysListUiState(), logger: logger) {
    loadSurveys();
  }

  final GetSurveysUseCase _getSurveysUseCase;
  StreamSubscription<Resource<List<dynamic>>>? _subscription;

  void loadSurveys() {
    logger.d('loadSurveys()', viewModel: 'SurveysListViewModel');
    _subscription?.cancel();

    _subscription = _getSurveysUseCase.call().listen(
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
              reason: 'Surveys loaded (${items.length})',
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
    logger.d('refresh()', viewModel: 'SurveysListViewModel');
    loadSurveys();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

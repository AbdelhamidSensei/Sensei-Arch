import 'dart:async';

import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/domain/domain_error_messages.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/recognition/domain/model/shout_out.dart';
import 'package:sensei/features/recognition/domain/usecase/get_top_performers_use_case.dart';
import 'package:sensei/features/recognition/domain/usecase/send_shout_out_use_case.dart';
import 'package:sensei/features/recognition/domain/usecase/watch_shout_outs_use_case.dart';
import 'package:sensei/features/recognition/presentation/recognition_ui_state.dart';

/// ViewModel for the recognition screen.
class RecognitionViewModel extends BaseViewModel<RecognitionUiState> {
  RecognitionViewModel({
    required GetTopPerformersUseCase getTopPerformersUseCase,
    required WatchShoutOutsUseCase watchShoutOutsUseCase,
    required SendShoutOutUseCase sendShoutOutUseCase,
    required AppLogger logger,
  })  : _getTopPerformersUseCase = getTopPerformersUseCase,
        _watchShoutOutsUseCase = watchShoutOutsUseCase,
        _sendShoutOutUseCase = sendShoutOutUseCase,
        super(const RecognitionUiState(), logger: logger) {
    _loadPerformers();
    _watchShoutOuts();
  }

  final GetTopPerformersUseCase _getTopPerformersUseCase;
  final WatchShoutOutsUseCase _watchShoutOutsUseCase;
  final SendShoutOutUseCase _sendShoutOutUseCase;
  StreamSubscription<Resource<List<dynamic>>>? _performersSub;
  StreamSubscription<List<ShoutOut>>? _shoutOutsSub;

  void _loadPerformers() {
    logger.d('loadPerformers()', viewModel: 'RecognitionViewModel');
    _performersSub?.cancel();

    _performersSub = _getTopPerformersUseCase.call().listen(
      (resource) {
        switch (resource) {
          case ResourceLoading():
            emit(
              state.copyWith(isLoading: true, errorMessage: null),
              reason: 'Loading performers',
            );
          case ResourceSuccess(data: final items):
            emit(
              state.copyWith(isLoading: false, performers: items, errorMessage: null),
              reason: 'Performers loaded (${items.length})',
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

  void _watchShoutOuts() {
    _shoutOutsSub?.cancel();
    _shoutOutsSub = _watchShoutOutsUseCase.call().listen(
      (shoutOuts) {
        emit(state.copyWith(shoutOuts: shoutOuts), reason: 'ShoutOuts updated');
      },
    );
  }

  Future<void> sendShoutOut({
    required int toEmployeeId,
    required String toName,
    required String message,
  }) async {
    await _sendShoutOutUseCase.call(
      toEmployeeId: toEmployeeId,
      toName: toName,
      message: message,
    );
  }

  void refresh() {
    _loadPerformers();
  }

  @override
  void dispose() {
    _performersSub?.cancel();
    _shoutOutsSub?.cancel();
    super.dispose();
  }
}

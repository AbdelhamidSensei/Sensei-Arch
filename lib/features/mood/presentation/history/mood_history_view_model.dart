import 'dart:async';

import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/domain/domain_error_messages.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/mood/domain/usecase/watch_average_mood_use_case.dart';
import 'package:sensei/features/mood/domain/usecase/watch_mood_history_use_case.dart';
import 'package:sensei/features/mood/presentation/history/mood_history_ui_state.dart';

/// ViewModel for the mood history screen.
class MoodHistoryViewModel extends BaseViewModel<MoodHistoryUiState> {
  MoodHistoryViewModel({
    required WatchMoodHistoryUseCase watchMoodHistoryUseCase,
    required WatchAverageMoodUseCase watchAverageMoodUseCase,
    required AppLogger logger,
  })  : _watchMoodHistoryUseCase = watchMoodHistoryUseCase,
        _watchAverageMoodUseCase = watchAverageMoodUseCase,
        super(const MoodHistoryUiState(), logger: logger) {
    _load();
  }

  final WatchMoodHistoryUseCase _watchMoodHistoryUseCase;
  final WatchAverageMoodUseCase _watchAverageMoodUseCase;
  StreamSubscription<Resource<List<dynamic>>>? _subscription;

  void _load() {
    _subscription?.cancel();
    _subscription = _watchMoodHistoryUseCase.call().listen(
      (resource) async {
        switch (resource) {
          case ResourceLoading():
            emit(state.copyWith(isLoading: true), reason: 'Loading');
          case ResourceSuccess(data: final items):
            final avg = await _watchAverageMoodUseCase.call();
            emit(
              state.copyWith(isLoading: false, entries: items, averageMood: avg),
              reason: 'History loaded (${items.length})',
            );
          case ResourceError(error: final e):
            emit(
              state.copyWith(
                isLoading: false,
                errorMessage: DomainErrorMessages.messageFor(e),
              ),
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

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/features/mood/domain/repository/mood_repository.dart';

/// Logs a mood for today.
class LogMoodUseCase {
  LogMoodUseCase({required MoodRepository repository, required AppLogger logger})
      : _repository = repository,
        _logger = logger;

  final MoodRepository _repository;
  final AppLogger _logger;

  Future<void> call({required int value, String? note}) {
    _logger.d('LogMoodUseCase invoked (value=$value)', useCase: 'LogMoodUseCase');
    return _repository.logMood(value: value, note: note);
  }
}

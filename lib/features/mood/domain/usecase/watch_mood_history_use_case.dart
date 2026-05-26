import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/mood/domain/model/mood_entry.dart';
import 'package:sensei/features/mood/domain/repository/mood_repository.dart';

/// Watches the last 30 days of mood entries.
class WatchMoodHistoryUseCase {
  WatchMoodHistoryUseCase({required MoodRepository repository, required AppLogger logger})
      : _repository = repository,
        _logger = logger;

  final MoodRepository _repository;
  final AppLogger _logger;

  Stream<Resource<List<MoodEntry>>> call() {
    _logger.d('WatchMoodHistoryUseCase invoked', useCase: 'WatchMoodHistoryUseCase');
    return _repository.watchLast30Days();
  }
}

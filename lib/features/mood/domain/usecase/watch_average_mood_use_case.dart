import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/features/mood/domain/repository/mood_repository.dart';

/// Gets the average mood value.
class WatchAverageMoodUseCase {
  WatchAverageMoodUseCase({required MoodRepository repository, required AppLogger logger})
      : _repository = repository,
        _logger = logger;

  final MoodRepository _repository;
  final AppLogger _logger;

  Future<double> call() {
    _logger.d('WatchAverageMoodUseCase invoked', useCase: 'WatchAverageMoodUseCase');
    return _repository.getAverageMood();
  }
}

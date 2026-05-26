// ═══════════════════════════════════════════════════════════════════
// FILE:     watch_shout_outs_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Watches locally stored shout-outs.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/features/recognition/domain/model/shout_out.dart';
import 'package:sensei/features/recognition/domain/repository/recognition_repository.dart';

/// Watches local shout-outs stream.
class WatchShoutOutsUseCase {
  WatchShoutOutsUseCase({
    required RecognitionRepository repository,
    required AppLogger logger,
  })  : _repository = repository,
        _logger = logger;

  final RecognitionRepository _repository;
  final AppLogger _logger;

  Stream<List<ShoutOut>> call() {
    _logger.d('WatchShoutOutsUseCase invoked', useCase: 'WatchShoutOutsUseCase');
    return _repository.watchShoutOuts();
  }
}

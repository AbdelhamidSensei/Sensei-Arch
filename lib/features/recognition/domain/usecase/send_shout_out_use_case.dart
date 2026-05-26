// ═══════════════════════════════════════════════════════════════════
// FILE:     send_shout_out_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Sends a shout-out to a colleague (stored locally).
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/features/recognition/domain/repository/recognition_repository.dart';

/// Sends a shout-out to a colleague.
class SendShoutOutUseCase {
  SendShoutOutUseCase({
    required RecognitionRepository repository,
    required AppLogger logger,
  })  : _repository = repository,
        _logger = logger;

  final RecognitionRepository _repository;
  final AppLogger _logger;

  Future<void> call({
    required int toEmployeeId,
    required String toName,
    required String message,
  }) {
    _logger.d('SendShoutOutUseCase invoked (to=$toName)', useCase: 'SendShoutOutUseCase');
    return _repository.sendShoutOut(
      toEmployeeId: toEmployeeId,
      toName: toName,
      message: message,
    );
  }
}

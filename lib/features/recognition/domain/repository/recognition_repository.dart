// ═══════════════════════════════════════════════════════════════════
// FILE:     recognition_repository.dart
// LAYER:    domain (repository interface)
// PURPOSE:  Contract for accessing recognition data.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/recognition/domain/model/shout_out.dart';
import 'package:sensei/features/recognition/domain/model/top_performer.dart';

/// Contract for accessing recognition data.
abstract class RecognitionRepository {
  /// Fetches top performers. Emits loading -> cache -> network result.
  Stream<Resource<List<TopPerformer>>> getTopPerformers();

  /// Watches locally stored shout-outs.
  Stream<List<ShoutOut>> watchShoutOuts();

  /// Sends a new shout-out (stored locally).
  Future<void> sendShoutOut({
    required int toEmployeeId,
    required String toName,
    required String message,
  });
}

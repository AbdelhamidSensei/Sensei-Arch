// ═══════════════════════════════════════════════════════════════════
// FILE:     newsletters_repository.dart
// LAYER:    domain (repository interface)
// PURPOSE:  Contract for accessing newsletter data from any source.
//
// WHO USES ME:
//   Use cases depend on this interface (not the implementation).
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/newsletters/domain/model/newsletter.dart';

/// Contract for accessing newsletter data.
abstract class NewslettersRepository {
  /// Fetches newsletters. Emits loading → cache → network result.
  Stream<Resource<List<Newsletter>>> getNewsletters({
    int page = 1,
    int limit = 20,
  });

  /// Fetches a single newsletter by [id].
  Stream<Resource<Newsletter>> getNewsletterById(int id);
}

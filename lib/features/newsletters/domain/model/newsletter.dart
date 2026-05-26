// ═══════════════════════════════════════════════════════════════════
// FILE:     newsletter.dart
// LAYER:    domain (pure business model)
// PURPOSE:  The domain model representing a Newsletter in the app.
//
// PLAIN ENGLISH:
//   What a "Newsletter" means to our app — not what the server sends
//   (that's the DTO), not what the database stores (that's the Entity).
//   Immutable via Freezed. Only contains fields the UI actually needs.
//
// WHO CREATES ME:
//   Mappers convert DTOs/Entities → this model.
//
// WHO USES ME:
//   UseCases return me; ViewModels display me; UI renders me.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'newsletter.freezed.dart';

/// A domain model representing a newsletter article.
@freezed
class Newsletter with _$Newsletter {
  const factory Newsletter({
    required int id,
    required String title,
    required String excerpt,
    required String body,
    required String heroImageUrl,
    required String authorName,
    required String authorAvatarUrl,
    required DateTime publishedAt,
    required String category,
    required int readTimeMinutes,
    required int likes,
  }) = _Newsletter;
}

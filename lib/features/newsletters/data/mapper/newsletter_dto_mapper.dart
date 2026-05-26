// ═══════════════════════════════════════════════════════════════════
// FILE:     newsletter_dto_mapper.dart
// LAYER:    data/mapper
// PURPOSE:  Converts NewsletterDto → Newsletter domain model.
//
// WHO USES ME:
//   NewslettersRepositoryImpl after fetching from API.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/features/newsletters/data/remote/dto/newsletter_dto.dart';
import 'package:sensei/features/newsletters/domain/model/newsletter.dart';

/// Converts a single [NewsletterDto] to a domain [Newsletter].
extension NewsletterDtoMapper on NewsletterDto {
  Newsletter toDomain() {
    return Newsletter(
      id: id,
      title: title,
      excerpt: excerpt,
      body: body,
      heroImageUrl: heroImageUrl,
      authorName: authorName,
      authorAvatarUrl: authorAvatarUrl,
      publishedAt: DateTime.parse(publishedAt),
      category: category,
      readTimeMinutes: readTimeMinutes,
      likes: likes,
    );
  }
}

/// Converts a list of [NewsletterDto]s to domain models.
extension NewsletterDtoListMapper on List<NewsletterDto> {
  List<Newsletter> toDomain() => map((dto) => dto.toDomain()).toList();
}
